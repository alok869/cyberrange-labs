# Binary Insight

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Use file, strings, and xxd to triage a tiny deterministic ELF artifact.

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

- Identify a file from its magic bytes.
- Extract useful printable strings before deeper analysis.

## Tasks

1. Classify mystery.bin.
2. Locate and submit the embedded flag.

## Success criteria

- Recover CR{***REDACTED***} from mystery.bin.

## Tools

`file`, `strings`, `xxd`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

File extensions are not authoritative.

</details>

<details><summary>Hint 2</summary>

Start with file mystery.bin.

</details>

<details><summary>Hint 3</summary>

Printable strings can reveal low-cost evidence.

</details>

<details><summary>Hint 4</summary>

Try strings -a mystery.bin.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-binary-insight && file mystery.bin && strings -a mystery.bin
```

</details>

---

<sub>Lab ID: `basics-binary-insight` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
