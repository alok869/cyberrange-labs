# Crack NTLM with Hashcat

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Recover a Windows NTLM hash using Hashcat mode 1000 and a tiny training wordlist.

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

- Identify an NTLM (MD4 UTF-16LE) digest.
- Crack it with Hashcat mode 1000 on a bounded wordlist.

## Tasks

1. Inspect target.ntlm and words.txt under /challenges/basics-ntlm-hashcat.
2. Recover the plaintext password and submit the lab flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`hashcat`, `john`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

NTLM digests are 32 hexadecimal characters.

</details>

<details><summary>Hint 2</summary>

Hashcat mode 1000 is NTLM.

</details>

<details><summary>Hint 3</summary>

Stay on the supplied words.txt; no external corpus is required.

</details>

<details><summary>Hint 4</summary>

Try: hashcat --potfile-disable -m 1000 -a 0 target.ntlm words.txt

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-ntlm-hashcat && hashcat --potfile-disable -m 1000 -a 0 target.ntlm words.txt
```

</details>

---

<sub>Lab ID: `basics-ntlm-hashcat` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
