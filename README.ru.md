# ![Глеб Орлиогло · Senior SRE & Platform Engineer](assets/network.svg)

[Сайт](https://glebvmx.github.io/ru/) · [Проекты](https://glebvmx.github.io/ru/projects/) · [Статьи](https://glebvmx.github.io/ru/articles/) · [Обо мне](https://glebvmx.github.io/ru/about/) · [English](https://github.com/glebvmx)

Глеб Орлиогло — **Senior SRE, платформенный инженер** и мейнтейнер Qedran.<br>
Операционные системы, сети и виртуализация.

## [Qedran](https://github.com/glebvmx/rattler)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/qedran-horizontal-dark.svg">
  <img src="assets/qedran-horizontal-light.svg" width="360" alt="QEDRAN — Quod Erat Demonstrandum.">
</picture>

**Designed for AI. Verified by mathematics.**

Qedran — независимый исследовательский язык системного программирования для ИИ-агентов, основанный на [Rattle от Anthropic](https://github.com/anthropics/rattle). Проект не связан с Anthropic официально. AnTT проверяет доказательства отдельных свойств при заданных допущениях. Корректность всего компилятора остаётся открытым вопросом. Планируем использовать сетевые библиотеки в Qedran NOS.

[Руководство по языку](https://github.com/glebvmx/rattler/blob/main/rattle/docs/GUIDE.md) · [Верификация](https://github.com/glebvmx/rattler/blob/main/VERIFICATION.md) · [История форка](https://github.com/glebvmx/rattler/blob/main/UPSTREAM.md)

### Проекты на Qedran — формальная верификация

Статус относится только к указанным свойствам при описанных в доказательствах условиях.

| Проект | Область | Проверенные свойства | Статус |
| --- | --- | --- | --- |
| [rattler-switch](https://github.com/glebvmx/rattler-switch) | Ethernet | [По одной копии на каждый разрешённый порт](https://github.com/glebvmx/rattler-switch/blob/fc489b89c1743c26d6d8993af1f19496a25aa110/bridge/proofs/Pipeline.antt#L265-L332) · [16 базовых свойств](https://github.com/glebvmx/rattler-switch/blob/fc489b89c1743c26d6d8993af1f19496a25aa110/PROOFS.md) | Verified |
| [rattler-stp](https://github.com/glebvmx/rattler-stp) | STP/RSTP | [Ацикличность и условия восстановления связи при обрыве одного ребра дерева](https://github.com/glebvmx/rattler-stp/blob/d36007bd3e5a797e890fcc9c6672adee6c872787/PROOFS.md#conditional-recovery) | Verified |
| [rattler-lean](https://github.com/glebvmx/rattler-lean) | Статический STP | [Оценка сходимости](https://github.com/glebvmx/rattler-lean/blob/744059234d12c67db95a933be5cd2a589577a6d8/docs/theorem.md) в [Lean 4](https://github.com/glebvmx/rattler-lean/blob/744059234d12c67db95a933be5cd2a589577a6d8/lean/STP/Proof.lean#L97-L116) и [AnTT](https://github.com/glebvmx/rattler-lean/blob/744059234d12c67db95a933be5cd2a589577a6d8/antt/src/Proof.antt#L79-L91) | Verified |
| [rattler-arp](https://github.com/glebvmx/rattler-arp) | ARP | [Обратимость 28-байтного кодека](https://github.com/glebvmx/rattler-arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/proofs/Codec.antt), [эквивалентность кеша с индексом и без него](https://github.com/glebvmx/rattler-arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/proofs/Indexed.antt#L85-L88) · [45 обязательств](https://github.com/glebvmx/rattler-arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/PROOFS.md#obligations) | Verified |
| [rattler-ip](https://github.com/glebvmx/rattler-ip) | IPv4/IPv6 | [Поиск самого длинного префикса](https://github.com/glebvmx/rattler-ip/blob/611a1ca292c5351f62732418ceba5be52feb767c/specs/Search.antt), [сборка полного набора фрагментов](https://github.com/glebvmx/rattler-ip/blob/611a1ca292c5351f62732418ceba5be52feb767c/PROOFS.md#packet-and-route-proofs-through-06) | Verified |
| [rattler-bgp](https://github.com/glebvmx/rattler-bgp) | BGP | — | [Planned](https://github.com/glebvmx/rattler-bgp/blob/90788a9294456b451a3af5954b04b24c59bfaaca/PROOFS.md) |
| [rattle-acl-engine](https://github.com/glebvmx/rattle-acl-engine) | IPv4 ACL | [Покрытие правил и контрпримеры](https://github.com/glebvmx/rattle-acl-engine/blob/2db62532f3745fd6a5d6f7f42ecd013114816cdd/checks/proofs/Coverage.antt#L259-L277) | Verified |
| [rattle-rnd](https://github.com/glebvmx/rattle-rnd) | LZ4 | [Правила строгого декодирования](https://github.com/glebvmx/rattle-rnd/blob/c7f364cad6d2a035d8598826878709864da002af/specs/Trace.antt#L274-L314), [эквивалентность моделям 0.1.4](https://github.com/glebvmx/rattle-rnd/blob/c7f364cad6d2a035d8598826878709864da002af/docs/VERIFICATION.md#compatibility-with-014) | Verified |

<details>
<summary>Границы доказательств и инструменты</summary>

- Для проверки шести реализаций использован [исходный компилятор Rattle от Anthropic](https://github.com/glebvmx/rattler/blob/d02b2e56673c5f1bb1422342b45fdbc02d642bc8/docs/ECOSYSTEM.md#built-with-rattler) (control A). Числа в таблице соответствуют именованным пунктам в отчётах проектов.
- Для коммутатора доказаны ограничения VLAN и изоляция портов.
- В модели STP после обрыва остаётся лес с одним резервным каналом между разделёнными компонентами. Для восстановления связи нужны стабильные роли портов и своевременная обработка событий.
- Для сборки IP-пакета каждый фрагмент после успешного разбиения должен прийти ровно один раз и без изменений.
- **Partial** · Для [ARP с полями переменной длины](https://github.com/glebvmx/rattler-arp/blob/4a516abf34fe4b6f30ab2488296ebcd3af2a7ad6/PROOFS.md?plain=1#L69) AnTT проверяет размеры и границы полей. Обратимость кодека в общем случае проверялась только тестами.

</details>

## Другие проекты

<p align="center">
<a href="https://github.com/glebvmx/clavirt"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/clavirt-dark.svg"><img src="assets/projects/ru/clavirt-light.svg" width="390" alt="CLAVIRT — Управляет виртуальными машинами QEMU/KVM через libvirt."></picture></a>
<a href="https://glebvmx.github.io/ru/projects/hop-nos/"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/hop-nos-dark.svg"><img src="assets/projects/ru/hop-nos-light.svg" width="390" alt="HOP NOS — Управляет маршрутами и возвращает рабочее ядро при сбое загрузки."></picture></a>
<a href="https://github.com/glebvmx/blood-lz4"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/blood-lz4-dark.svg"><img src="assets/projects/ru/blood-lz4-light.svg" width="390" alt="blood-lz4 — Декодер LZ4 и замеры скорости на одинаковых входных данных."></picture></a>
<a href="https://github.com/glebvmx/gitlab-restic-drive"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/gitlab-restic-drive-dark.svg"><img src="assets/projects/ru/gitlab-restic-drive-light.svg" width="390" alt="gitlab-restic-drive — Шифрует копии GitLab и проверяет данные при записи в Google Drive."></picture></a>
<a href="https://github.com/glebvmx/ctx"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/ctx-dark.svg"><img src="assets/projects/ru/ctx-light.svg" width="390" alt="CTX — Сохраняет решения и ссылки на строки кода в коммитах Git."></picture></a>
<a href="https://github.com/glebvmx/llm-bench"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/llm-bench-dark.svg"><img src="assets/projects/ru/llm-bench-light.svg" width="390" alt="LLM Bench — Проверяет, как языковые модели решают задачи SRE и DevOps."></picture></a>
</p>

**Документация CTX** &nbsp; [RU](https://glebvmx.github.io/ctx/ru/docs/) · [EN](https://glebvmx.github.io/ctx/docs/) &nbsp; &nbsp; **Бэкапы GitLab** &nbsp; [RU](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.ru.md) · [EN](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.md)

<details>
<summary>Демо, архитектура и замеры</summary>

- CLAVIRT · [Первый запуск](https://github.com/glebvmx/clavirt/blob/main/README.ru.md#первый-запуск) · [Пример Terraform](https://glebvmx.github.io/ru/projects/clavirt/#managed-services)
- HOP NOS · [Архитектура системы](https://glebvmx.github.io/ru/projects/hop-nos/#architecture)
- blood-lz4 · [Сравнение декодеров](https://github.com/glebvmx/blood-lz4/blob/main/results/v0.1.2/matrix/summary.md)
- rattler-lean · [Замеры проверки](https://github.com/glebvmx/rattler-lean/blob/main/results/v0.1.0/summary.md)
- rattle-rnd · [Как повторить замеры](https://github.com/glebvmx/rattle-rnd/blob/main/docs/BENCHMARKS.md)
- rattle-acl-engine · [Эксперименты с масштабированием](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/scaling.md)
- LLM Bench · [Пример отчёта](https://glebvmx.github.io/llm-bench/sample-report.html)

</details>

## Статьи

- [Как декодер LZ4 на Rattle ускорился в 9,7 раза на блоке с повторами](https://glebvmx.github.io/ru/articles/rattle-lz4-forwarding/) · [EN](https://glebvmx.github.io/articles/rattle-lz4-forwarding/)
- [Как расстояние в 56 байтов повлияло на распаковку LZ4 в Blood](https://glebvmx.github.io/ru/articles/blood-lz4/) · [EN](https://glebvmx.github.io/articles/blood-lz4/)
- [Два блока LZ4, один результат. Почему один из них неверен?](https://glebvmx.github.io/ru/articles/rattle-strict-lz4/) · [EN](https://glebvmx.github.io/articles/rattle-strict-lz4/)
- [Декодер LZ4 на Rattle — один буфер для многих блоков](https://glebvmx.github.io/ru/articles/rattle-decode-into/) · [EN](https://glebvmx.github.io/articles/rattle-decode-into/)
- [Как CTX сохраняет инженерный контекст между сессиями ИИ-агентов](https://glebvmx.github.io/ru/articles/why-ctx/) · [EN](https://glebvmx.github.io/articles/why-ctx/)
- [Оценка языковых моделей на задачах инфраструктуры](https://glebvmx.github.io/ru/articles/evaluating-llms/) · [EN](https://glebvmx.github.io/articles/evaluating-llms/)

## Форки

- **Experimental** · [rattle-registry](https://github.com/glebvmx/rattle-registry) — форк [реестра пакетов сообщества](https://github.com/papaonlegs/rattle-registry). Результат проверки [леммы сканера](https://github.com/glebvmx/rattle-registry/blob/987fd1acf5a665304ed5096c8030ea111ecd7106/tools/scan/proofs/VerdictLaws.antt#L37-L38) в этом форке не опубликован.
- **Исследования безопасности** · [ARTEX](https://github.com/glebvmx/artex) — форк [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX). Сообщество BaaRai продолжает разработку проекта `Autumn-27/ARTEX`.
