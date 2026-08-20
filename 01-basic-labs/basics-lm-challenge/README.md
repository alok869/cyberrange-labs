# LM Hash Challenge

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Second LM drill with a different short training password.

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

- Practice LM cracking on a fresh digest.
- Confirm the empty second-half pattern.

## Tasks

1. Crack target.lm under /challenges/basics-lm-challenge.
2. Submit the lab flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`john`, `hashcat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Stay on the supplied words.txt.

</details>

<details><summary>Hint 2</summary>

john --format=LM is enough for this short password.

</details>

<details><summary>Hint 3</summary>

Look for AAD3B435B51404EE as the empty half marker.

</details>

<details><summary>Hint 4</summary>

Submit CR{***REDACTED***} after recovery.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-lm-challenge && john --format=LM --wordlist=words.txt target.lm && john --show --format=LM target.lm
```

</details>

---

<sub>Lab ID: `basics-lm-challenge` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
