# Crack the RAR File Hash

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Use John the Ripper against a pre-extracted RAR5 hash from a password-protected training archive.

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

- Work from a rar2john-style hash rather than guessing blindly.
- Recover an archive password with a tiny wordlist.

## Tasks

1. Inspect secret.rar and secret.hash under /challenges/basics-rar-starter.
2. Crack secret.hash, open the archive, and submit the contained flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`hashcat`, `unrar`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

secret.hash is already in Hashcat/John RAR5 form; you do not need to reinvent rar2john.

</details>

<details><summary>Hint 2</summary>

Use the supplied words.txt only.

</details>

<details><summary>Hint 3</summary>

Hashcat mode 13000 handles RAR5. Try: hashcat --potfile-disable -m 13000 -a 0 secret.hash words.txt

</details>

<details><summary>Hint 4</summary>

After cracking, unrar with the recovered password to read the flag file.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-rar-starter && hashcat --potfile-disable -m 13000 -a 0 secret.hash words.txt
```

</details>

---

<sub>Lab ID: `basics-rar-starter` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
