# ZIP Dictionary Attack

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Recover a password-protected ZIP with a tiny training wordlist.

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

- Perform a bounded ZIP dictionary attack.
- Extract the flag file from the archive.

## Tasks

1. Inspect secret.zip under /challenges/basics-zip-dict.
2. Crack the password using words.txt and read the flag.

## Success criteria

- Complete the exercise, then read flag.txt for your submission flag and verify with ./verify.sh.

## Tools

`unzip`, `hashcat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Stay on the supplied words.txt — do not pull RockYou.

</details>

<details><summary>Hint 2</summary>

A simple loop with unzip -P works for tiny lists.

</details>

<details><summary>Hint 3</summary>

Example: while read p; do unzip -P "$p" -t secret.zip && echo CRACKED:$p && break; done < words.txt

</details>

<details><summary>Hint 4</summary>

Then unzip -P <password> -p secret.zip to print the flag.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-zip-dict && while read p; do unzip -P "$p" -t secret.zip >/dev/null 2>&1 && echo "$p" && break; done < words.txt && cat flag.txt
```

</details>

---

<sub>Lab ID: `basics-zip-dict` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
