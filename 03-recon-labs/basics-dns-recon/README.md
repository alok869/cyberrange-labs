# DNS Recon Mission

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-recon-1f6feb)

Analyze a local zone dump and resolver hints to recover a hidden training record.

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

- Read DNS zone data without a live recursive resolver.
- Extract a TXT/flag record from the training zone.

## Tasks

1. Inspect zone.txt and hosts hints under /challenges/basics-dns-recon.
2. Recover the TXT flag record.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`dig`, `grep`, `python3`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Start by reading zone.txt like a zone transfer dump.

</details>

<details><summary>Hint 2</summary>

Look for TXT records near evidence.cyberrange.local.

</details>

<details><summary>Hint 3</summary>

query_zone.py can print TXT answers from the dump.

</details>

<details><summary>Hint 4</summary>

No live RF or external DNS is required.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
grep CR{ /challenges/basics-dns-recon/zone.txt
```

</details>

---

<sub>Lab ID: `basics-dns-recon` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
