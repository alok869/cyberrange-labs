# Crack the SHA512 Hash

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Identify and crack an unsalted SHA-512 digest with a deliberately small wordlist.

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

- Recognize a raw SHA-512 digest.
- Run a bounded dictionary attack in CPU mode.

## Tasks

1. Inspect the files under /challenges/basics-sha512-starter.
2. Crack target.sha512 with words.txt.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`hashcat`, `john`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

A raw SHA-512 digest contains 128 hexadecimal characters.

</details>

<details><summary>Hint 2</summary>

Hashcat mode 1700 handles raw SHA-512.

</details>

<details><summary>Hint 3</summary>

Use the supplied words.txt instead of a large password corpus.

</details>

<details><summary>Hint 4</summary>

Try: hashcat --potfile-disable -m 1700 -a 0 target.sha512 words.txt

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-sha512-starter && hashcat --potfile-disable -m 1700 -a 0 target.sha512 words.txt
```

</details>

---

<sub>Lab ID: `basics-sha512-starter` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
