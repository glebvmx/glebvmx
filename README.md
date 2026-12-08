# Gleb Orlioglo

Senior Site Reliability Engineer (SRE) and Platform Engineer working on Linux, networking, virtualization and distributed systems. I design for recovery. A restore is complete when the next operator can verify the state they recovered.

## CTX

[CTX](https://github.com/glebvmx/ctx) is persistent engineering context infrastructure. It keeps tasks, decisions and their revision history in PostgreSQL. Each search result cites specific lines in a pinned Git commit. The recovery guide shows how to check a restored database against a known citation before reopening traffic.

[Architecture](https://github.com/glebvmx/ctx/blob/main/docs/architecture.md) · [Recovery guide](https://github.com/glebvmx/ctx/blob/main/docs/operations.md) · [Releases](https://github.com/glebvmx/ctx/releases) · [v0.2.1 test run](https://github.com/glebvmx/ctx/actions/runs/48109492092) · [Release Quality Dashboard](https://glebvmx.github.io/ctx/quality/)

## LLM Bench

[LLM Bench](https://github.com/glebvmx/llm-bench) evaluates API-hosted and local models on DevOps and SRE tasks. Each model gets the same task definitions. Terraform, Kubernetes and Go tooling checks the generated artifacts. An independent model grades written incident explanations. The sample report shows the results of a local run.

[Evaluation methodology](https://github.com/glebvmx/llm-bench/blob/main/docs/architecture.md) · [Task definitions](https://github.com/glebvmx/llm-bench/blob/main/tests.json) · [Sample test report](https://glebvmx.github.io/llm-bench/sample-report.html)
