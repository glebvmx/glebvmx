# Gleb Orlioglo

**Senior SRE / Platform Engineer** · [Website](https://glebvmx.github.io/) · [RU](https://glebvmx.github.io/ru/)

My systems engineering work spans Linux networking, virtualization and formal verification.

## Infrastructure

- [CLAVIRT](https://github.com/glebvmx/clavirt) — Go control plane for QEMU/KVM via libvirt. [Read-only demo](https://github.com/glebvmx/clavirt#try-the-project)
- [HOP NOS](https://glebvmx.github.io/projects/hop-nos/) — Linux network OS with a Go userland and A/B kernel rollback.

## Systems Research & Formal Verification

- [rattle-rnd](https://github.com/glebvmx/rattle-rnd) decodes LZ4 blocks. [AnTT proofs](https://github.com/glebvmx/rattle-rnd/blob/main/docs/VERIFICATION.md) show that buffer reuse preserves the output. [Reproducible benchmarks](https://github.com/glebvmx/rattle-rnd/blob/main/docs/BENCHMARKS.md)
- [rattle-acl-engine](https://github.com/glebvmx/rattle-acl-engine) checks IPv4 ACL changes with [AnTT proofs and counterexamples](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/verification.md). [Scaling experiments](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/scaling.md)

## Engineering Tools

- [CTX](https://github.com/glebvmx/ctx) links engineering decisions to exact lines in Git commits.
- [LLM Bench](https://github.com/glebvmx/llm-bench) validates model-generated Terraform configurations, Kubernetes manifests and Go code.

## Engineering Articles

- [EN](https://glebvmx.github.io/articles/rattle-strict-lz4/) · [RU](https://glebvmx.github.io/ru/articles/rattle-strict-lz4/) — Strict LZ4 decoding (interactive)
- [EN](https://glebvmx.github.io/articles/rattle-decode-into/) · [RU](https://glebvmx.github.io/ru/articles/rattle-decode-into/) — One buffer, many LZ4 blocks
- [EN](https://glebvmx.github.io/articles/why-ctx/) · [RU](https://glebvmx.github.io/ru/articles/why-ctx/) — Persistent context for AI agents
- [EN](https://glebvmx.github.io/articles/evaluating-llms/) · [RU](https://glebvmx.github.io/ru/articles/evaluating-llms/) — LLMs on infrastructure tasks
