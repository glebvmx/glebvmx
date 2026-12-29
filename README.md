# ![Gleb Orlioglo · Senior SRE & Platform Engineer](assets/network.svg)

[Website](https://glebvmx.github.io/) · [Projects](https://glebvmx.github.io/projects/) · [Articles](https://glebvmx.github.io/articles/) · [About](https://glebvmx.github.io/about/) · [Русский](https://glebvmx.github.io/ru/)

I'm Gleb Orlioglo, a **Senior SRE and Platform Engineer**. My work spans infrastructure engineering, operating systems, networking, virtualization and systems programming.

I develop **[CLAVIRT](https://github.com/glebvmx/clavirt)**, a virtualization management platform, and **[HOP NOS](https://glebvmx.github.io/projects/hop-nos/)**, a Linux-based network operating system.

I maintain an independent research lab where I explore performance optimization, programming languages and formal verification.

## Infrastructure & operating systems

**[CLAVIRT](https://github.com/glebvmx/clavirt)** manages QEMU/KVM virtual machines through libvirt. The [read-only demo](https://github.com/glebvmx/clavirt#try-the-project) shows the control plane at work. The [Terraform example](https://glebvmx.github.io/projects/clavirt/#managed-services) shows how to connect an application to a private database in a local plan.

**[HOP NOS](https://glebvmx.github.io/projects/hop-nos/)** manages routing and network policy. It boots a new kernel on a trial basis and keeps the last confirmed image available for rollback. [System architecture](https://glebvmx.github.io/projects/hop-nos/#architecture)

## Systems programming & formal verification

- **[blood-lz4](https://github.com/glebvmx/blood-lz4)** — an LZ4 block decoder with [comparative benchmarks](https://github.com/glebvmx/blood-lz4/blob/main/results/v0.1.2/matrix/summary.md). A 56-byte match distance turned out to matter.
- **[rattle-rnd](https://github.com/glebvmx/rattle-rnd)** — an LZ4 decoder that reuses its output buffer. [AnTT proofs](https://github.com/glebvmx/rattle-rnd/blob/main/docs/VERIFICATION.md) cover output equivalence. [Reproduce the benchmarks](https://github.com/glebvmx/rattle-rnd/blob/main/docs/BENCHMARKS.md).
- **[rattle-acl-engine](https://github.com/glebvmx/rattle-acl-engine)** — checks IPv4 policy changes and produces a packet that demonstrates a violation. [Proofs and counterexamples](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/verification.md) · [Scaling experiments](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/scaling.md)

## AI engineering

- [CTX](https://github.com/glebvmx/ctx) preserves engineering decisions across agent sessions and traces them to lines in specific Git commits. [Docs](https://glebvmx.github.io/ctx/docs/) · [RU](https://glebvmx.github.io/ctx/ru/docs/)
- [LLM Bench](https://github.com/glebvmx/llm-bench) evaluates models on infrastructure tasks using validators for Terraform, Kubernetes and Go. [Sample report](https://glebvmx.github.io/llm-bench/sample-report.html)

## Backup & recovery

[gitlab-restic-drive](https://github.com/glebvmx/gitlab-restic-drive) stores encrypted GitLab backups in Google Drive using Restic and verifies the data during transfer. [Guide](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.md) · [RU](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.ru.md)

## Selected writing

- [Why Rattle decoded a repetitive LZ4 block 9.7× faster](https://glebvmx.github.io/articles/rattle-lz4-forwarding/) · [RU](https://glebvmx.github.io/ru/articles/rattle-lz4-forwarding/)
- [How a 56-byte gap changed LZ4 decoding in Blood](https://glebvmx.github.io/articles/blood-lz4/) · [RU](https://glebvmx.github.io/ru/articles/blood-lz4/)
- [Strict LZ4 decoding, an interactive walkthrough](https://glebvmx.github.io/articles/rattle-strict-lz4/) · [RU](https://glebvmx.github.io/ru/articles/rattle-strict-lz4/)
- [One buffer, many LZ4 blocks](https://glebvmx.github.io/articles/rattle-decode-into/) · [RU](https://glebvmx.github.io/ru/articles/rattle-decode-into/)
- [Persistent context for AI agents](https://glebvmx.github.io/articles/why-ctx/) · [RU](https://glebvmx.github.io/ru/articles/why-ctx/)
- [Evaluating LLMs on infrastructure tasks](https://glebvmx.github.io/articles/evaluating-llms/) · [RU](https://glebvmx.github.io/ru/articles/evaluating-llms/)

## Forks

- **Programming languages** · [Rattle](https://github.com/glebvmx/rattle) is an independently maintained fork of [anthropics/rattle](https://github.com/anthropics/rattle).
- **Security research** · [ARTEX](https://github.com/glebvmx/artex) is a fork of [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX), the community continuation of `Autumn-27/ARTEX`.
