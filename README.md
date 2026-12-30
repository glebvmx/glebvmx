# ![Gleb Orlioglo · Senior SRE & Platform Engineer](assets/network.svg)

[Website](https://glebvmx.github.io/) · [Projects](https://glebvmx.github.io/projects/) · [Articles](https://glebvmx.github.io/articles/) · [About](https://glebvmx.github.io/about/) · [Русский](README.ru.md)

I'm Gleb Orlioglo, a **Senior SRE and Platform Engineer**. I work on infrastructure, operating systems, networks and virtualization. I develop **[CLAVIRT](https://github.com/glebvmx/clavirt)** and **[HOP NOS](https://glebvmx.github.io/projects/hop-nos/)**.

In my independent research lab, I explore systems programming, performance optimization and formal verification.

## Projects

<p align="center">
<a href="https://github.com/glebvmx/clavirt"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/clavirt-dark.svg"><img src="assets/projects/clavirt-light.svg" width="390" alt="CLAVIRT — Manage QEMU/KVM virtual machines through libvirt."></picture></a>
<a href="https://glebvmx.github.io/projects/hop-nos/"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/hop-nos-dark.svg"><img src="assets/projects/hop-nos-light.svg" width="390" alt="HOP NOS — Route traffic, apply network policies and roll back a failed kernel boot."></picture></a>
<a href="https://github.com/glebvmx/blood-lz4"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/blood-lz4-dark.svg"><img src="assets/projects/blood-lz4-light.svg" width="390" alt="blood-lz4 — Compare LZ4 block decoders on the same inputs and trace a 56-byte gap."></picture></a>
<a href="https://github.com/glebvmx/rattler-lean"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/rattler-lean-dark.svg"><img src="assets/projects/rattler-lean-light.svg" width="390" alt="rattler-lean — When does STP converge? Compare proofs in Lean 4 and AnTT."></picture></a>
<a href="https://github.com/glebvmx/rattle-rnd"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/rattle-rnd-dark.svg"><img src="assets/projects/rattle-rnd-light.svg" width="390" alt="rattle-rnd — Reuse one output buffer across LZ4 blocks and verify the decoded bytes."></picture></a>
<a href="https://github.com/glebvmx/rattle-acl-engine"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/rattle-acl-engine-dark.svg"><img src="assets/projects/rattle-acl-engine-light.svg" width="390" alt="rattle-acl-engine — Compare IPv4 access policies and see which packet violates a constraint."></picture></a>
<a href="https://github.com/glebvmx/gitlab-restic-drive"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/gitlab-restic-drive-dark.svg"><img src="assets/projects/gitlab-restic-drive-light.svg" width="390" alt="gitlab-restic-drive — Encrypt GitLab backups with Restic and verify them on Google Drive."></picture></a>
<a href="https://github.com/glebvmx/ctx"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ctx-dark.svg"><img src="assets/projects/ctx-light.svg" width="390" alt="CTX — Keep decisions across agent sessions with citations tied to Git commits."></picture></a>
<a href="https://github.com/glebvmx/llm-bench"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/llm-bench-dark.svg"><img src="assets/projects/llm-bench-light.svg" width="390" alt="LLM Bench — Evaluate models on infrastructure tasks with automated validators."></picture></a>
</p>

**CTX docs** &nbsp; [EN](https://glebvmx.github.io/ctx/docs/) · [RU](https://glebvmx.github.io/ctx/ru/docs/) &nbsp; &nbsp; **GitLab backup guide** &nbsp; [EN](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.md) · [RU](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.ru.md)

<details>
<summary>Demos, architecture, benchmarks and proofs</summary>

- CLAVIRT · [Read-only demo](https://github.com/glebvmx/clavirt#try-the-project) · [Terraform example](https://glebvmx.github.io/projects/clavirt/#managed-services)
- HOP NOS · [System architecture](https://glebvmx.github.io/projects/hop-nos/#architecture)
- blood-lz4 · [Comparative benchmarks](https://github.com/glebvmx/blood-lz4/blob/main/results/v0.1.2/matrix/summary.md)
- rattler-lean · [STP convergence theorem](https://github.com/glebvmx/rattler-lean/blob/main/docs/theorem.md) · [Verification benchmarks](https://github.com/glebvmx/rattler-lean/blob/main/results/v0.1.0/summary.md)
- rattle-rnd · [AnTT proofs](https://github.com/glebvmx/rattle-rnd/blob/main/docs/VERIFICATION.md) · [Reproduce the benchmarks](https://github.com/glebvmx/rattle-rnd/blob/main/docs/BENCHMARKS.md)
- rattle-acl-engine · [Proofs and counterexamples](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/verification.md) · [Scaling experiments](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/scaling.md)
- LLM Bench · [Sample report](https://glebvmx.github.io/llm-bench/sample-report.html)

</details>

## Selected writing

- [Why Rattle decoded a repetitive LZ4 block 9.7× faster](https://glebvmx.github.io/articles/rattle-lz4-forwarding/) · [RU](https://glebvmx.github.io/ru/articles/rattle-lz4-forwarding/)
- [How a 56-byte gap changed LZ4 decoding in Blood](https://glebvmx.github.io/articles/blood-lz4/) · [RU](https://glebvmx.github.io/ru/articles/blood-lz4/)

<details>
<summary>More articles in English and Russian</summary>

- [Strict LZ4 decoding, an interactive walkthrough](https://glebvmx.github.io/articles/rattle-strict-lz4/) · [RU](https://glebvmx.github.io/ru/articles/rattle-strict-lz4/)
- [One buffer, many LZ4 blocks](https://glebvmx.github.io/articles/rattle-decode-into/) · [RU](https://glebvmx.github.io/ru/articles/rattle-decode-into/)
- [Persistent context for AI agents](https://glebvmx.github.io/articles/why-ctx/) · [RU](https://glebvmx.github.io/ru/articles/why-ctx/)
- [Evaluating LLMs on infrastructure tasks](https://glebvmx.github.io/articles/evaluating-llms/) · [RU](https://glebvmx.github.io/ru/articles/evaluating-llms/)

</details>

## Forks

- **Programming languages** · [Rattle](https://github.com/glebvmx/rattle) is an independently maintained fork of [anthropics/rattle](https://github.com/anthropics/rattle).
- **Security research** · [ARTEX](https://github.com/glebvmx/artex) is a fork of [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX), the community continuation of `Autumn-27/ARTEX`.
