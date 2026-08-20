# Hash Hunter

![medium](https://img.shields.io/badge/difficulty-medium-d29922) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Identify an unknown hash type first, then crack it with the matching Hashcat mode.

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

- Fingerprint a digest before choosing a mode.
- Crack the identified SHA-256 hash.

## Tasks

1. Inspect mystery.hash — no mode tip is given up front.
2. Identify, crack, and submit the flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`hashcat`, `john`, `hashid`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Count hex characters: 64 hex chars often means SHA-256.

</details>

<details><summary>Hint 2</summary>

hashid or hashcat --identify can help.

</details>

<details><summary>Hint 3</summary>

Once identified, use mode 1400 with words.txt.

</details>

<details><summary>Hint 4</summary>

Try: hashcat --potfile-disable -m 1400 -a 0 mystery.hash words.txt

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-hash-hunter && hashcat --potfile-disable -m 1400 -a 0 mystery.hash words.txt
```

</details>

---

<sub>Lab ID: `basics-hash-hunter` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
