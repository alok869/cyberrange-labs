# Binwalk Treasure

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Use binwalk/foremost to find a ZIP hidden behind a JPEG cover.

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

- Detect embedded archives with binwalk.
- Carve and read the treasure flag.

## Tasks

1. Inspect treasure.jpg.
2. Carve the embedded ZIP and read treasure.txt.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`binwalk`, `foremost`, `unzip`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

binwalk treasure.jpg

</details>

<details><summary>Hint 2</summary>

binwalk -e treasure.jpg or foremost -i treasure.jpg

</details>

<details><summary>Hint 3</summary>

Look for treasure.txt inside the carved ZIP.

</details>

<details><summary>Hint 4</summary>

strings may also reveal the flag quickly.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/forensics-binwalk-treasure && binwalk treasure.jpg && strings -a treasure.jpg | grep CR{
```

</details>

---

<sub>Lab ID: `forensics-binwalk-treasure` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
