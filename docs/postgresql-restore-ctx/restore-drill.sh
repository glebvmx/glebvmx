#!/usr/bin/env bash
set -euo pipefail

expected_commit=cff88bd00d1150a96bce08f7d4119510b7b8642a
actual_commit=$(git rev-parse HEAD)
[[ "$actual_commit" == "$expected_commit" && -z "$(git status --porcelain)" ]] || {
  echo 'Run this script from a clean CTX v0.2.1 checkout.' >&2
  exit 1
}
image=postgres@sha256:a0aa83bb6b608d6d3471e79745b6be0fd25f09d1ae6a2ad87bb4b0074816ffbf
work=$(mktemp -d)
container=
cleanup() {
  if [[ -n "$container" ]]; then docker rm -f --volumes "$container" >/dev/null; fi
  rm -rf -- "$work"
}
trap cleanup EXIT

POSTGRES_PASSWORD=$(python -c 'import secrets; print(secrets.token_hex(24))')
printf "POSTGRES_PASSWORD=%s\n" "$POSTGRES_PASSWORD" > "$work/postgres.env"
socket_dir="$work/socket"
mkdir -m 1777 "$socket_dir"
container=$(docker run -d --network none --env-file "$work/postgres.env" \
  --volume "$socket_dir:/ctx-socket" "$image" \
  postgres -c listen_addresses= -c unix_socket_directories=/run/postgresql,/ctx-socket)
for ((attempt=0; attempt<60; attempt++)); do
  if docker exec "$container" pg_isready -h /ctx-socket -U postgres >/dev/null 2>&1; then break; fi
  sleep 1
done
if ! docker exec "$container" pg_isready -h /ctx-socket -U postgres; then
  docker logs "$container" >&2
  exit 1
fi
export SOURCE_DSN="postgresql://postgres:$POSTGRES_PASSWORD@/ctx_source?host=$socket_dir"
export RESTORE_DSN="postgresql://postgres:$POSTGRES_PASSWORD@/ctx_restored?host=$socket_dir"
docker exec "$container" createdb -h /ctx-socket -U postgres ctx_source
docker exec "$container" createdb -h /ctx-socket -U postgres ctx_restored
printf 'CTX commit: %s\n' "$actual_commit"
docker exec "$container" psql -h /ctx-socket -U postgres -Atc 'SHOW server_version'
docker exec "$container" pg_dump --version
docker exec "$container" pg_restore --version

# The pinned CTX fixture uses Python assertions to verify the seed data.
PYTHONOPTIMIZE=0 KS_PG_DSN="$SOURCE_DSN" python examples/engineering-workflow/run.py --record "$work/demo.json"
docker exec "$container" pg_dump -h /ctx-socket -U postgres --format=custom --dbname=ctx_source > "$work/ctx.dump"
printf 'Custom archive created\n'

python - <<'PYTHON'
import os

from ks.store import Store

source = Store(os.environ["SOURCE_DSN"])
current = source.get_operational_context("example", "dev")
if current["revision"] != 1:
    raise SystemExit("Expected source revision 1 before the post-backup update")
source.put_operational_context(
    "example", "dev", expected_revision=1, author="restore-drill",
    body=current["body"] | {"progress": "Written after the backup"},
)
if source.get_operational_context("example", "dev")["revision"] != 2:
    raise SystemExit("Expected source revision 2 after the post-backup update")
print("Source context revision after backup: 2")
PYTHON

docker exec -i "$container" pg_restore -h /ctx-socket -U postgres --exit-on-error \
  --single-transaction --dbname=ctx_restored < "$work/ctx.dump"
printf 'pg_restore: exit 0\n'

python - "$work/demo.json" <<'PYTHON'
import hashlib
import json
import os
from pathlib import Path
import sys

from ks.store import Store
from ks.tasks import TaskBoard

def require(condition, message):
    if not condition:
        raise SystemExit(f"Restore verification failed: {message}")


baseline = json.loads(Path(sys.argv[1]).read_text())
source = Store(os.environ["SOURCE_DSN"])
restored = Store(os.environ["RESTORE_DSN"])
expected = baseline["source"]
namespace = baseline["namespace"]
corpus = restored.resolve_active_for_namespace(namespace)
require(
    corpus == source.resolve_active_for_namespace(namespace),
    "active corpus differs from source",
)
require(
    corpus["corpus_id"] != restored.resolve_active_for_namespace("sample")["corpus_id"],
    "namespaces share a corpus",
)
hit, = restored.search(corpus_id=corpus["corpus_id"], mode="fts", q="retry", limit=10)["hits"]
require(
    hit["citation"] == expected["citation"],
    "search citation differs from baseline",
)
fragment = restored.get_fragment(
    corpus_id=corpus["corpus_id"], repository=hit["repository"],
    commit_sha=hit["commit_sha"], path=hit["path"],
    start_line=hit["start_line"], end_line=hit["end_line"],
)
fixture = Path("examples/engineering-workflow/retry-policy.txt").read_text().splitlines()
expected_lines = "\n".join(fixture[hit["start_line"] - 1 : hit["end_line"]])
fixture_digest = hashlib.sha256(expected_lines.encode("utf-8")).hexdigest()
require(
    fixture_digest == expected["digest"] == fragment["content_hash"],
    "source fragment SHA-256 mismatch",
)
require(
    fragment["citation"] == expected["citation"],
    "fragment citation differs from baseline",
)
task_id = baseline["task"]["id"]
task = TaskBoard(restored).get(namespace, task_id, history=True)
require(
    task == TaskBoard(source).get(namespace, task_id, history=True),
    "restored task or history differs from source",
)
require(
    task["task"]["status"] == "blocked" and task["events"][0]["action"] == "block",
    "expected a blocked task with block as the latest event",
)
context = restored.get_operational_context(namespace, "dev")
require(
    context["revision"] == 1 and context["body"]["progress"] is None,
    "expected snapshot revision 1 without the post-backup update",
)
require(
    expected["citation"] in context["body"]["confirmed_state"]["evidence_refs"],
    "restored context is missing the citation",
)
require(
    source.get_operational_context(namespace, "dev")["revision"] == 2,
    "source no longer shows the post-backup revision",
)
print("Namespace: active corpus matches; second namespace points to its own corpus")
print(f"Restored citation: {fragment['citation']}")
print(f"Source content SHA-256: {fragment['content_hash']}")
events = ", ".join(event["action"] for event in reversed(task["events"]))
print(f"Restored task: {task['task']['status']}, version {task['task']['version']}, events: {events}")
print("Restored context: revision 1, citation preserved, post-backup update absent")
print("Restore verification: PASS")
PYTHON
