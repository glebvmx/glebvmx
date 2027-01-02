# ![Gleb Orlioglo · Senior SRE & Platform Engineer](assets/network.svg)

I’m Gleb Orlioglo, a **Senior SRE & Platform Engineer**. I work on Linux virtualization, network operating systems and proofs about how packets move through a network.

[Portfolio](https://glebvmx.github.io/) · [Projects](https://glebvmx.github.io/projects/) · [Articles](https://glebvmx.github.io/articles/) · [About me](https://glebvmx.github.io/about/)

## [Qedran](https://qedran.dev/)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/qedran-horizontal-dark.svg">
  <img src="assets/qedran-horizontal-light.svg" width="360" alt="QEDRAN — Quod Erat Demonstrandum.">
</picture>

**Designed for AI. Verified by mathematics.**

I maintain Qedran, a systems programming language for AI agents. [Try the packet forwarding example](https://qedran.dev/#example) to see when a router should drop a packet. AnTT checks proofs of specific properties under stated assumptions. Full compiler correctness remains open.

[Language source](https://github.com/glebvmx/rattler) · [Language guide](https://github.com/glebvmx/rattler/blob/main/rattle/docs/GUIDE.md) · [Verification](https://github.com/glebvmx/rattler/blob/main/VERIFICATION.md)

Qedran is an independent project derived from [Anthropic’s Rattle](https://github.com/anthropics/rattle). It has no official affiliation with Anthropic. [Source and attribution](https://github.com/glebvmx/rattler/blob/main/UPSTREAM.md)

## Networking and verification

- **Switching** · [L2 Switch](https://github.com/glebvmx/l2-switch) forwards Ethernet frames. [STP](https://github.com/glebvmx/stp) studies recovery after a link fails.
- **Addressing and policy** · [ARP](https://github.com/glebvmx/arp) resolves IPv4 addresses. [IP Prefix](https://github.com/glebvmx/ip-prefix) selects routes. [ACL Engine](https://github.com/glebvmx/acl-engine) checks policy changes.
- **Experimental** · [Qedran NOS](https://github.com/glebvmx/qedran-nos) explores a two-port router. Integration with the libraries is planned.
- **Design stage** · [BGP](https://github.com/glebvmx/bgp), [OSPF](https://github.com/glebvmx/ospf) and [BFD](https://github.com/glebvmx/bfd) have design plans. Verified implementations remain open.

<details>
<summary>Seven verification studies, assumptions and source revisions</summary>

Each link identifies a specific property and the revision used to check it.

- [Switch](https://github.com/glebvmx/l2-switch) · [One copy per eligible port](https://github.com/glebvmx/l2-switch/blob/fc489b89c1743c26d6d8993af1f19496a25aa110/bridge/proofs/Pipeline.antt#L265-L332) · [16 core properties](https://github.com/glebvmx/l2-switch/blob/fc489b89c1743c26d6d8993af1f19496a25aa110/PROOFS.md)
- [STP](https://github.com/glebvmx/stp) · [Acyclicity and conditional recovery after one tree link fails](https://github.com/glebvmx/stp/blob/d36007bd3e5a797e890fcc9c6672adee6c872787/PROOFS.md#conditional-recovery)
- [STP proofs](https://github.com/glebvmx/stp-lean) · [Convergence bound](https://github.com/glebvmx/stp-lean/blob/744059234d12c67db95a933be5cd2a589577a6d8/docs/theorem.md) in [Lean 4](https://github.com/glebvmx/stp-lean/blob/744059234d12c67db95a933be5cd2a589577a6d8/lean/STP/Proof.lean#L97-L116) and [AnTT](https://github.com/glebvmx/stp-lean/blob/744059234d12c67db95a933be5cd2a589577a6d8/antt/src/Proof.antt#L79-L91)
- [ARP](https://github.com/glebvmx/arp) · [28-byte codec round trip](https://github.com/glebvmx/arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/proofs/Codec.antt), [indexed cache equivalence](https://github.com/glebvmx/arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/proofs/Indexed.antt#L85-L88) · [45 obligations](https://github.com/glebvmx/arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/PROOFS.md#obligations)
- [IP Prefix](https://github.com/glebvmx/ip-prefix) · [Longest prefix match](https://github.com/glebvmx/ip-prefix/blob/611a1ca292c5351f62732418ceba5be52feb767c/specs/Search.antt), [reassembly of complete fragment sets](https://github.com/glebvmx/ip-prefix/blob/611a1ca292c5351f62732418ceba5be52feb767c/PROOFS.md#packet-and-route-proofs-through-06)
- [ACL Engine](https://github.com/glebvmx/acl-engine) · [Policy coverage and counterexamples](https://github.com/glebvmx/acl-engine/blob/2db62532f3745fd6a5d6f7f42ecd013114816cdd/checks/proofs/Coverage.antt#L259-L277)
- [LZ4 decoder](https://github.com/glebvmx/rattle-rnd) · [Strict decoding rules](https://github.com/glebvmx/rattle-rnd/blob/c7f364cad6d2a035d8598826878709864da002af/specs/Trace.antt#L274-L314), [model equivalence with 0.1.4](https://github.com/glebvmx/rattle-rnd/blob/c7f364cad6d2a035d8598826878709864da002af/docs/VERIFICATION.md#compatibility-with-014)

- The six implementation studies use the [preserved upstream compiler](https://github.com/glebvmx/rattler/blob/d02b2e56673c5f1bb1422342b45fdbc02d642bc8/docs/ECOSYSTEM.md#built-with-rattler) (control A). The STP comparison uses Lean 4 and AnTT.
- The switch proofs cover VLAN membership and port isolation.
- The STP model assumes a forest and one spare link across the cut. Recovery requires stable port roles and timely events.
- IP reassembly requires each fragment from a successful split to arrive exactly once, unchanged.
- **Partial** · For [variable-width ARP](https://github.com/glebvmx/arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/PROOFS.md?plain=1#L69), AnTT checks sizes and field boundaries. The general round trip has test coverage only.

</details>

## Infrastructure and systems

<p align="center">
<a href="https://github.com/glebvmx/clavirt"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/clavirt-dark.svg"><img src="assets/projects/clavirt-light.svg" width="390" alt="CLAVIRT — Manage QEMU/KVM virtual machines through libvirt."></picture></a>
<a href="https://glebvmx.github.io/projects/hop-nos/"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/hop-nos-dark.svg"><img src="assets/projects/hop-nos-light.svg" width="390" alt="HOP NOS — Route traffic, apply network policies and roll back a failed kernel boot."></picture></a>
<a href="https://github.com/glebvmx/blood-lz4"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/blood-lz4-dark.svg"><img src="assets/projects/blood-lz4-light.svg" width="390" alt="blood-lz4 — Compare LZ4 block decoders on the same inputs and trace a 56-byte gap."></picture></a>
<a href="https://github.com/glebvmx/gitlab-restic-drive"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/gitlab-restic-drive-dark.svg"><img src="assets/projects/gitlab-restic-drive-light.svg" width="390" alt="gitlab-restic-drive — Encrypt GitLab backups with Restic and verify them on Google Drive."></picture></a>
<a href="https://github.com/glebvmx/ctx"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ctx-dark.svg"><img src="assets/projects/ctx-light.svg" width="390" alt="CTX — Keep decisions across agent sessions with citations tied to Git commits."></picture></a>
<a href="https://github.com/glebvmx/llm-bench"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/llm-bench-dark.svg"><img src="assets/projects/llm-bench-light.svg" width="390" alt="LLM Bench — Evaluate models on infrastructure tasks with automated validators."></picture></a>
</p>

[CTX docs](https://glebvmx.github.io/ctx/docs/) · [GitLab backup guide](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.md)

<details>
<summary>Demos, architecture and benchmarks</summary>

- CLAVIRT · [Read-only demo](https://github.com/glebvmx/clavirt#try-the-project) · [Terraform example](https://glebvmx.github.io/projects/clavirt/#managed-services)
- HOP NOS · [System architecture](https://glebvmx.github.io/projects/hop-nos/#architecture)
- blood-lz4 · [Comparative benchmarks](https://github.com/glebvmx/blood-lz4/blob/main/results/v0.1.2/matrix/summary.md)
- STP proofs · [Verification benchmarks](https://github.com/glebvmx/stp-lean/blob/main/results/v0.1.0/summary.md)
- LZ4 decoder · [Reproduce the benchmarks](https://github.com/glebvmx/rattle-rnd/blob/main/docs/BENCHMARKS.md)
- ACL Engine · [Scaling experiments](https://github.com/glebvmx/acl-engine/blob/main/docs/scaling.md)
- LLM Bench · [Sample report](https://glebvmx.github.io/llm-bench/sample-report.html)

</details>

## Articles

- [Why decoding a repetitive LZ4 block was 9.7× faster](https://glebvmx.github.io/articles/rattle-lz4-forwarding/)
- [How a 56-byte gap changed LZ4 decoding in Blood](https://glebvmx.github.io/articles/blood-lz4/)
- [Strict LZ4 decoding, an interactive walkthrough](https://glebvmx.github.io/articles/rattle-strict-lz4/)
- [One buffer, many LZ4 blocks](https://glebvmx.github.io/articles/rattle-decode-into/)
- [Persistent context for AI agents](https://glebvmx.github.io/articles/why-ctx/)
- [Evaluating LLMs on infrastructure tasks](https://glebvmx.github.io/articles/evaluating-llms/)

## Forks

- **Experimental** · [Package registry](https://github.com/glebvmx/rattle-registry) is a fork of the [community package registry](https://github.com/papaonlegs/rattle-registry). Its [scanner lemma](https://github.com/glebvmx/rattle-registry/blob/987fd1acf5a665304ed5096c8030ea111ecd7106/tools/scan/proofs/VerdictLaws.antt#L37-L38) has no published check in this fork.
- **Security research** · [ARTEX](https://github.com/glebvmx/artex) is a fork of [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX), the community continuation of `Autumn-27/ARTEX`.
