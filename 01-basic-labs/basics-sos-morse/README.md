# SOS Code Uncovered

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Decode a Morse training message from a text transcript to recover the flag.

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

- Translate Morse code symbols into plaintext.
- Recognize SOS and adjacent letters that encode a flag payload.

## Tasks

1. Read signal.txt under /challenges/basics-sos-morse.
2. Decode the Morse and submit the recovered flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`python3`, `cat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Dots are '.', dashes are '-', and '/' separates words.

</details>

<details><summary>Hint 2</summary>

SOS is ... --- ...

</details>

<details><summary>Hint 3</summary>

A short Morse chart is included as morse_chart.txt.

</details>

<details><summary>Hint 4</summary>

Decode letters between the braces after CR.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-sos-morse && python3 decode_morse.py signal.txt && cat flag.txt
```

</details>

---

<sub>Lab ID: `basics-sos-morse` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
