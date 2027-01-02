# ![Gleb Orlioglo · Senior SRE & Platform Engineer](assets/network.svg)

[Portfolio](https://glebvmx.github.io/) · [Projects](https://glebvmx.github.io/projects/) · [Articles](https://glebvmx.github.io/articles/) · [About me](https://glebvmx.github.io/about/)

## Areas of expertise

- Site Reliability Engineering
- Linux & Systems Engineering
- Networking & Routing
- Virtualization & Storage
- Kubernetes & Cloud Infrastructure
- Infrastructure Automation & CI/CD
- Observability & Security

## Research interests

- Systems Programming
- Programming Language Design
- Formal Verification
- AI-Assisted Engineering

## Virtualization and networking

<p align="center">
<a href="https://github.com/glebvmx/clavirt"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/clavirt-dark.svg"><img src="assets/projects/clavirt-light.svg" width="390" alt="CLAVIRT — Manage QEMU/KVM virtual machines through libvirt."></picture></a>
<a href="https://glebvmx.github.io/projects/hop-nos/"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/hop-nos-dark.svg"><img src="assets/projects/hop-nos-light.svg" width="390" alt="HOP NOS — Route traffic, apply network policies and roll back a failed kernel boot."></picture></a>
</p>

- **[CLAVIRT](https://github.com/glebvmx/clavirt)** exposes a Go API for managing QEMU/KVM guests through libvirt. The [read-only demo](https://github.com/glebvmx/clavirt#try-the-project) uses a simulated host. [Terraform example](https://glebvmx.github.io/projects/clavirt/#managed-services)
- **[HOP NOS](https://glebvmx.github.io/projects/hop-nos/)** runs a Go userland on Linux. A trial boot keeps the last confirmed kernel available for rollback. [Boot and routing architecture](https://glebvmx.github.io/projects/hop-nos/#architecture)

## Reliability and automation

<p align="center">
<a href="https://github.com/glebvmx/gitlab-restic-drive"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/gitlab-restic-drive-dark.svg"><img src="assets/projects/gitlab-restic-drive-light.svg" width="390" alt="gitlab-restic-drive — Encrypt GitLab backups with Restic and verify them on Google Drive."></picture></a>
<a href="https://github.com/glebvmx/llm-bench"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/llm-bench-dark.svg"><img src="assets/projects/llm-bench-light.svg" width="390" alt="LLM Bench — Evaluate models on infrastructure tasks with automated validators."></picture></a>
</p>

- **[GitLab backup guide](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.md)** covers resumable uploads and SHA-256 checks on backups retrieved from Google Drive.
- **[LLM Bench](https://glebvmx.github.io/llm-bench/)** checks Terraform configurations, Kubernetes manifests and Go programs. [Explore a sample report](https://glebvmx.github.io/llm-bench/sample-report.html)

## Developer platforms

<p align="center">
<picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ork-dark.svg"><img src="assets/projects/ork-light.svg" width="390" alt="Ork — Coordinate work, reviews and chat across engineering agents."></picture>
<a href="https://github.com/glebvmx/ctx"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ctx-dark.svg"><img src="assets/projects/ctx-light.svg" width="390" alt="CTX — Keep decisions across agent sessions with citations tied to Git commits."></picture></a>
</p>

- **Ork** assigns tasks to coding agents and routes changes to a separate reviewer. The team can follow handoffs in chat.
- **[CTX](https://github.com/glebvmx/ctx)** stores project decisions in PostgreSQL. Each citation points to specific lines in a Git revision. [CTX docs](https://glebvmx.github.io/ctx/docs/) · [PostgreSQL restore drill](https://github.com/glebvmx/glebvmx/blob/main/docs/postgresql-restore-ctx/restore-drill.sh)

## Systems programming and language research

<p align="center">
<a href="https://qedran.dev/"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/qedran-horizontal-dark.svg"><img src="assets/qedran-horizontal-light.svg" width="360" alt="QEDRAN — Quod Erat Demonstrandum."></picture></a>
<a href="https://github.com/glebvmx/blood-lz4"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/blood-lz4-dark.svg"><img src="assets/projects/blood-lz4-light.svg" width="390" alt="blood-lz4 — Compare LZ4 block decoders on the same inputs and trace a 56-byte gap."></picture></a>
</p>

- **[Qedran](https://qedran.dev/)** is an independent systems language derived from [Anthropic’s Rattle](https://github.com/anthropics/rattle). [Try the hop counter](https://qedran.dev/#example) and follow the AnTT proof for the counter rule. [Language source](https://qedran.dev/source) · [Guide](https://qedran.dev/guide) · [Verification limits](https://qedran.dev/verification)
- **[Blood LZ4](https://github.com/glebvmx/blood-lz4)** decodes compressed blocks into reusable buffers. [Step through a block](https://glebvmx.github.io/articles/rattle-strict-lz4/) or [compare decoder benchmarks](https://github.com/glebvmx/blood-lz4/blob/main/results/v0.1.2/matrix/summary.md).

<details>
<summary>Networking experiments and proof records</summary>

- [L2 Switch](https://github.com/glebvmx/l2-switch) and [STP](https://github.com/glebvmx/stp) explore Ethernet forwarding and recovery after a link fails. [Compare proofs in Lean 4 and AnTT](https://github.com/glebvmx/stp-lean).
- [ARP](https://github.com/glebvmx/arp), [IP Prefix](https://github.com/glebvmx/ip-prefix) and [ACL Engine](https://github.com/glebvmx/acl-engine) cover address resolution, route selection and policy changes.
- [Qedran NOS](https://github.com/glebvmx/qedran-nos) is an experimental two-port router for a Linux VM. [Network Specs](https://github.com/glebvmx/network-specs) tracks requirements back to networking standards.
- [Seven verification studies](https://qedran.dev/studies#verification) link to the exact revisions and assumptions for each result.

</details>

## Articles

- [Persistent context for AI agents](https://glebvmx.github.io/articles/why-ctx/)
- [Evaluating LLMs on infrastructure tasks](https://glebvmx.github.io/articles/evaluating-llms/)
- [How a 56-byte gap changed LZ4 decoding in Blood](https://glebvmx.github.io/articles/blood-lz4/)
- [One buffer, many LZ4 blocks](https://glebvmx.github.io/articles/rattle-decode-into/)
- [Why decoding a repetitive LZ4 block was 9.7× faster](https://glebvmx.github.io/articles/rattle-lz4-forwarding/)
