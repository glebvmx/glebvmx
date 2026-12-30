# ![Глеб Орлиогло · Senior SRE & Platform Engineer](assets/network.svg)

[Сайт](https://glebvmx.github.io/ru/) · [Проекты](https://glebvmx.github.io/ru/projects/) · [Статьи](https://glebvmx.github.io/ru/articles/) · [Обо мне](https://glebvmx.github.io/ru/about/) · [English](https://github.com/glebvmx)

Я Глеб Орлиогло, **Senior SRE и платформенный инженер**. Работаю с инфраструктурой, операционными системами, сетями и виртуализацией. Разрабатываю **[CLAVIRT](https://github.com/glebvmx/clavirt)** и **[HOP NOS](https://glebvmx.github.io/ru/projects/hop-nos/)**.

В собственной исследовательской лаборатории занимаюсь системным программированием, оптимизацией производительности и формальной верификацией.

## Проекты

<p align="center">
<a href="https://github.com/glebvmx/clavirt"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/clavirt-dark.svg"><img src="assets/projects/ru/clavirt-light.svg" width="390" alt="CLAVIRT — Управляет виртуальными машинами QEMU/KVM через libvirt."></picture></a>
<a href="https://glebvmx.github.io/ru/projects/hop-nos/"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/hop-nos-dark.svg"><img src="assets/projects/ru/hop-nos-light.svg" width="390" alt="HOP NOS — Управляет маршрутами и возвращает рабочее ядро при сбое загрузки."></picture></a>
<a href="https://github.com/glebvmx/blood-lz4"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/blood-lz4-dark.svg"><img src="assets/projects/ru/blood-lz4-light.svg" width="390" alt="blood-lz4 — Декодер LZ4 и замеры скорости на одинаковых входных данных."></picture></a>
<a href="https://github.com/glebvmx/rattler-lean"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/rattler-lean-dark.svg"><img src="assets/projects/ru/rattler-lean-light.svg" width="390" alt="rattler-lean — При каких условиях STP сходится? Два доказательства в Lean 4 и AnTT."></picture></a>
<a href="https://github.com/glebvmx/rattle-rnd"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/rattle-rnd-dark.svg"><img src="assets/projects/ru/rattle-rnd-light.svg" width="390" alt="rattle-rnd — Повторно использует один буфер для распаковки блоков LZ4."></picture></a>
<a href="https://github.com/glebvmx/rattle-acl-engine"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/rattle-acl-engine-dark.svg"><img src="assets/projects/ru/rattle-acl-engine-light.svg" width="390" alt="rattle-acl-engine — Находит пакет, который два набора правил IPv4 обработают по-разному."></picture></a>
<a href="https://github.com/glebvmx/gitlab-restic-drive"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/gitlab-restic-drive-dark.svg"><img src="assets/projects/ru/gitlab-restic-drive-light.svg" width="390" alt="gitlab-restic-drive — Шифрует копии GitLab и проверяет данные при записи в Google Drive."></picture></a>
<a href="https://github.com/glebvmx/ctx"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/ctx-dark.svg"><img src="assets/projects/ru/ctx-light.svg" width="390" alt="CTX — Сохраняет решения и ссылки на строки кода в коммитах Git."></picture></a>
<a href="https://github.com/glebvmx/llm-bench"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/projects/ru/llm-bench-dark.svg"><img src="assets/projects/ru/llm-bench-light.svg" width="390" alt="LLM Bench — Проверяет, как языковые модели решают задачи SRE и DevOps."></picture></a>
</p>

**Документация CTX** &nbsp; [RU](https://glebvmx.github.io/ctx/ru/docs/) · [EN](https://glebvmx.github.io/ctx/docs/) &nbsp; &nbsp; **Бэкапы GitLab** &nbsp; [RU](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.ru.md) · [EN](https://github.com/glebvmx/gitlab-restic-drive/blob/main/README.md)

<details>
<summary>Демо, архитектура, замеры и доказательства</summary>

- CLAVIRT · [Первый запуск](https://github.com/glebvmx/clavirt/blob/main/README.ru.md#первый-запуск) · [Пример Terraform](https://glebvmx.github.io/ru/projects/clavirt/#managed-services)
- HOP NOS · [Архитектура системы](https://glebvmx.github.io/ru/projects/hop-nos/#architecture)
- blood-lz4 · [Сравнение декодеров](https://github.com/glebvmx/blood-lz4/blob/main/results/v0.1.2/matrix/summary.md)
- rattler-lean · [Теорема о сходимости STP](https://github.com/glebvmx/rattler-lean/blob/main/docs/theorem.md) · [Замеры проверки](https://github.com/glebvmx/rattler-lean/blob/main/results/v0.1.0/summary.md)
- rattle-rnd · [Доказательства на AnTT](https://github.com/glebvmx/rattle-rnd/blob/main/docs/VERIFICATION.md) · [Как повторить замеры](https://github.com/glebvmx/rattle-rnd/blob/main/docs/BENCHMARKS.md)
- rattle-acl-engine · [Доказательства и контрпримеры](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/verification.md) · [Эксперименты с масштабированием](https://github.com/glebvmx/rattle-acl-engine/blob/main/docs/scaling.md)
- LLM Bench · [Пример отчёта](https://glebvmx.github.io/llm-bench/sample-report.html)

</details>

## Избранные статьи

- [Как декодер LZ4 на Rattle ускорился в 9,7 раза на блоке с повторами](https://glebvmx.github.io/ru/articles/rattle-lz4-forwarding/) · [EN](https://glebvmx.github.io/articles/rattle-lz4-forwarding/)
- [Как расстояние в 56 байтов повлияло на распаковку LZ4 в Blood](https://glebvmx.github.io/ru/articles/blood-lz4/) · [EN](https://glebvmx.github.io/articles/blood-lz4/)

<details>
<summary>Ещё статьи на русском и английском</summary>

- [Два блока LZ4, один результат. Почему один из них неверен?](https://glebvmx.github.io/ru/articles/rattle-strict-lz4/) · [EN](https://glebvmx.github.io/articles/rattle-strict-lz4/)
- [Декодер LZ4 на Rattle — один буфер для многих блоков](https://glebvmx.github.io/ru/articles/rattle-decode-into/) · [EN](https://glebvmx.github.io/articles/rattle-decode-into/)
- [Как CTX сохраняет инженерный контекст между сессиями ИИ-агентов](https://glebvmx.github.io/ru/articles/why-ctx/) · [EN](https://glebvmx.github.io/articles/why-ctx/)
- [Оценка языковых моделей на задачах инфраструктуры](https://glebvmx.github.io/ru/articles/evaluating-llms/) · [EN](https://glebvmx.github.io/articles/evaluating-llms/)

</details>

## Форки

- **Языки программирования** · [Rattle](https://github.com/glebvmx/rattle) — независимый форк [anthropics/rattle](https://github.com/anthropics/rattle), который я поддерживаю.
- **Исследования безопасности** · [ARTEX](https://github.com/glebvmx/artex) — форк [BaaRai/ARTEX](https://github.com/BaaRai/ARTEX). Сообщество BaaRai продолжает разработку проекта `Autumn-27/ARTEX`.
