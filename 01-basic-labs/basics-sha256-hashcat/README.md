# Hashcat - sha256

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Crack a raw SHA-256 digest with Hashcat mode 1400 and a tiny wordlist.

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

- Recognize the hash format for this challenge.
- Crack it with Hashcat mode 1400 on a bounded wordlist.

## Tasks

1. Inspect files under /challenges/basics-sha256-hashcat.
2. Crack target.sha256 with words.txt and submit the lab flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`hashcat`, `john`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Hashcat mode 1400 matches this digest family.

</details>

<details><summary>Hint 2</summary>

Use only the supplied words.txt.

</details>

<details><summary>Hint 3</summary>

Try: hashcat --potfile-disable -m 1400 -a 0 target.sha256 words.txt

</details>

<details><summary>Hint 4</summary>

Submit the lab flag after recovering the password.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-sha256-hashcat && hashcat --potfile-disable -m 1400 -a 0 target.sha256 words.txt
```

</details>

---

<sub>Lab ID: `basics-sha256-hashcat` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
