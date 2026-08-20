# Stego Starter Pack

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Extract a passphrase-protected payload from a WAV cover using steghide.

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

- Use steghide extract with a training passphrase.
- Recover an embedded text flag from a WAV cover.

## Tasks

1. Inspect cover.wav under /challenges/basics-steghide-starter.
2. Extract the embedded secret with the passphrase from hints/wordlist.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`steghide`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

steghide works on JPEG/BMP/WAV/AU covers.

</details>

<details><summary>Hint 2</summary>

Passphrase candidates are in words.txt.

</details>

<details><summary>Hint 3</summary>

Try: steghide extract -sf cover.wav -p stegpass1 -xf out.txt

</details>

<details><summary>Hint 4</summary>

Read out.txt for the flag.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'

The cracked password, wrapped in `CR{...}`, is your flag.
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/basics-steghide-starter && steghide extract -sf cover.wav -p stegpass1 -xf /tmp/steg-out.txt -f
```

</details>

---

<sub>Lab ID: `basics-steghide-starter` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
