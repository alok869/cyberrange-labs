# Polyglot File

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Triage a GIF/ZIP polyglot and recover the flag from the ZIP view.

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

- Recognize polyglot file formats.
- Open the ZIP perspective of the polyglot.

## Tasks

1. Inspect mystery.gif.
2. Extract flag.txt via unzip or strings.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`file`, `binwalk`, `unzip`, `strings`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

file mystery.gif may only show GIF.

</details>

<details><summary>Hint 2</summary>

binwalk often reveals the ZIP.

</details>

<details><summary>Hint 3</summary>

unzip mystery.gif can work on polyglots.

</details>

<details><summary>Hint 4</summary>

strings -a mystery.gif | grep CR{

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/forensics-polyglot && unzip -p mystery.gif flag.txt || strings -a mystery.gif | grep CR{
```

</details>

---

<sub>Lab ID: `forensics-polyglot` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
