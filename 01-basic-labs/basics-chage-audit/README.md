# User Password Aging Audit

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Audit a mocked /etc/shadow + chage report to find the stale training account and its flag.

---

## Quick start

```bash
docker compose up -d          # start the lab
docker compose exec toolbox bash   # get your attack shell
```

This lab is artifact-only - there is no web service. Everything you
need is in the working directory of the toolbox shell.

When you're done:

```bash
docker compose down -v
```

## Objectives

- Read password-aging fields from a shadow/chage export.
- Identify the account that violates aging policy.

## Tasks

1. Inspect shadow_excerpt.txt and chage_report.txt.
2. Find the flagged account note and submit the flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`grep`, `python3`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Look for accounts with Max days = 99999 or lastchg anomalies.

</details>

<details><summary>Hint 2</summary>

chage_report.txt is a pre-rendered chage -l style dump.

</details>

<details><summary>Hint 3</summary>

The flag is recorded next to the non-compliant account.

</details>

<details><summary>Hint 4</summary>

grep CR{ chage_report.txt

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
grep -F 'CR{' /challenges/basics-chage-audit/chage_report.txt
```

</details>

---

<sub>Lab ID: `basics-chage-audit` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
