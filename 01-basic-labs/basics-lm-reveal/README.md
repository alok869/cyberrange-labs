# LM Hash Reveal

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Crack a legacy Windows LM hash and notice the 7-character split behaviour.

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

- Recognize an LM hash and its empty-half marker.
- Recover a short LM password with john.

## Tasks

1. Inspect target.lm under /challenges/basics-lm-reveal.
2. Crack it and submit the lab flag.

## Success criteria

- Crack the hash, recover the password, wrap it in CR{...}, and verify with ./verify.sh.

## Tools

`john`, `hashcat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

LM uppercases and splits passwords into two 7-character halves.

</details>

<details><summary>Hint 2</summary>

AAD3B435B51404EE means an empty half (password length ≤ 7).

</details>

<details><summary>Hint 3</summary>

Try: john --format=LM --wordlist=words.txt target.lm

</details>

<details><summary>Hint 4</summary>

Hashcat mode 3000 also works on LM halves.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-lm-reveal && john --format=LM --wordlist=words.txt target.lm && john --show --format=LM target.lm
```

</details>

---

<sub>Lab ID: `basics-lm-reveal` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
