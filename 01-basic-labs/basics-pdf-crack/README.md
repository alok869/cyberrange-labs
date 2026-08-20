# PDF Password Crack

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

An evidence PDF was bagged inside a password-protected ZIP — crack the container and recover the flag from the PDF.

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

- Crack a password-protected evidence container.
- Recover a flag embedded in a PDF artifact.

## Tasks

1. Crack evidence.zip under /challenges/basics-pdf-crack.
2. Extract report.pdf and recover the flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`unzip`, `strings`, `pdftotext`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

The PDF itself is inside an encrypted ZIP container.

</details>

<details><summary>Hint 2</summary>

Use words.txt with unzip -P trials.

</details>

<details><summary>Hint 3</summary>

After extraction, strings report.pdf often reveals the flag.

</details>

<details><summary>Hint 4</summary>

Password length is short by design.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-pdf-crack && unzip -P pdftrain1 -o evidence.zip && strings report.pdf && cat flag.txt
```

</details>

---

<sub>Lab ID: `basics-pdf-crack` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
