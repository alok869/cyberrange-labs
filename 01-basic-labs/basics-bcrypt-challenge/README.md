# Bcrypt Challenge

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Crack a low-cost bcrypt hash with a tiny wordlist (CPU-friendly cost).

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

- Recognize a bcrypt ($2b$) hash.
- Crack a short-cost bcrypt with a bounded wordlist.

## Tasks

1. Inspect target.bcrypt under /challenges/basics-bcrypt-challenge.
2. Recover the password and submit the flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`hashcat`, `john`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

bcrypt hashes start with $2a$/$2b$/$2y$.

</details>

<details><summary>Hint 2</summary>

Hashcat mode 3200 handles bcrypt.

</details>

<details><summary>Hint 3</summary>

Cost is deliberately low for training; stay on words.txt.

</details>

<details><summary>Hint 4</summary>

Try: hashcat --potfile-disable -m 3200 -a 0 target.bcrypt words.txt

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-bcrypt-challenge && hashcat --potfile-disable -m 3200 -a 0 target.bcrypt words.txt
```

</details>

---

<sub>Lab ID: `basics-bcrypt-challenge` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
