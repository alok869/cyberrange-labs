# Volatility Starter — Process List

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Analyze a canned Volatility pslist export (small dump alternative) to find the malicious process flag.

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

- Read a pslist-style process table.
- Spot the suspicious process carrying the flag.

## Tasks

1. Inspect pslist.txt (analyst export from a prior memory capture).
2. Submit the flag tied to the suspicious process.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`grep`, `less`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Full RAM dumps are omitted for size; use the canned pslist export.

</details>

<details><summary>Hint 2</summary>

Look for odd process names.

</details>

<details><summary>Hint 3</summary>

grep -i flag pslist.txt or grep CR{

</details>

<details><summary>Hint 4</summary>

NOTES.txt explains the export provenance.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
grep -F 'CR{' /challenges/forensics-vol-pslist/pslist.txt
```

</details>

---

<sub>Lab ID: `forensics-vol-pslist` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
