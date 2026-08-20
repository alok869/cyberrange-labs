# Volatility Starter — Hashdump

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Read a canned hashdump export and crack the short local account password.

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

- Parse a sam.hashdump style export.
- Crack the training NTLM and collect the flag.

## Tasks

1. Inspect hashdump.txt.
2. Crack the NTLM for user memuser and submit the flag.

## Success criteria

- Recover memlab1 and submit CR{***REDACTED***}.

## Tools

`hashcat`, `john`, `grep`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

hashdump lines look like user:rid:LM:NTLM:::

</details>

<details><summary>Hint 2</summary>

Extract the NTLM field into target.ntlm

</details>

<details><summary>Hint 3</summary>

Hashcat mode 1000 with words.txt

</details>

<details><summary>Hint 4</summary>

FLAG.txt records the lab flag after you confirm the password.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/forensics-vol-hashdump && hashcat --potfile-disable -m 1000 -a 0 target.ntlm words.txt && cat FLAG.txt
```

</details>

---

<sub>Lab ID: `forensics-vol-hashdump` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
