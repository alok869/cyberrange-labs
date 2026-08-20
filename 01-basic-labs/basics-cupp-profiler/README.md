# Common User Passwords Profiler

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Build a tiny CUPP-style wordlist from a user profile, then crack a SHA-256 hash.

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

- Derive candidate passwords from personal details.
- Crack a hash with the profile-generated list.

## Tasks

1. Read profile.txt and run build_wordlist.py.
2. Crack target.sha256 with the generated list.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`python3`, `hashcat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

CUPP-style lists combine names, years, and punctuation.

</details>

<details><summary>Hint 2</summary>

build_wordlist.py writes cupp_words.txt.

</details>

<details><summary>Hint 3</summary>

Hashcat mode 1400 for the SHA-256 target.

</details>

<details><summary>Hint 4</summary>

Try: hashcat --potfile-disable -m 1400 -a 0 target.sha256 cupp_words.txt

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-cupp-profiler && python3 build_wordlist.py && hashcat --potfile-disable -m 1400 -a 0 target.sha256 cupp_words.txt
```

</details>

---

<sub>Lab ID: `basics-cupp-profiler` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
