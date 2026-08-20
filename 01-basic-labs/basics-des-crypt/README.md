# BSDiCrypt / DES Crypt Break

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Crack a legacy descrypt (/etc/passwd-style) hash with john or hashcat.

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

- Recognize classic DES crypt hashes.
- Crack one with a tiny wordlist.

## Tasks

1. Inspect target.crypt under /challenges/basics-des-crypt.
2. Recover the password and submit the flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`john`, `hashcat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Traditional descrypt hashes are 13 characters (salt+hash).

</details>

<details><summary>Hint 2</summary>

john --format=descrypt or hashcat -m 1500.

</details>

<details><summary>Hint 3</summary>

Use words.txt only.

</details>

<details><summary>Hint 4</summary>

Try: john --format=descrypt --wordlist=words.txt target.crypt

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-des-crypt && john --format=descrypt --wordlist=words.txt target.crypt && john --show --format=descrypt target.crypt
```

</details>

---

<sub>Lab ID: `basics-des-crypt` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
