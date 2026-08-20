# Bruteforce Hidden Files and Directories

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-recon-1f6feb)

Enumerate a tiny local web root with Gobuster and recover a flag from a hidden directory.

---

## Quick start

```bash
docker compose up -d          # start the lab
docker compose exec toolbox bash   # get your attack shell
```

From your host the target is exposed on:

- <http://localhost:8080>  (container port `8080`)

From inside the toolbox use the hostname `lab`, e.g. `curl http://lab:8080/`.

When you're done:

```bash
docker compose down -v
```

## Objectives

- Run a directory brute-force against a local training site.
- Fetch the flag from the discovered path.

## Tasks

1. Point Gobuster at http://lab:8080 using wordlist.txt.
2. Retrieve /secret/flag.txt and submit the flag.

## Success criteria

- Discover /secret/ and submit CR{***REDACTED***}.

## Tools

`gobuster`, `curl`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

The primary service listens on port 8080 inside the lab network.

</details>

<details><summary>Hint 2</summary>

Use the wordlist next to the challenge README, not a huge external list.

</details>

<details><summary>Hint 3</summary>

Try: gobuster dir -u http://lab:8080 -w wordlist.txt

</details>

<details><summary>Hint 4</summary>

Once you see /secret, curl the flag file beneath it.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
gobuster dir -u http://lab:8080 -w /challenges/basics-gobuster-dirs/wordlist.txt && curl -fsS http://lab:8080/secret/flag.txt
```

</details>

---

<sub>Lab ID: `basics-gobuster-dirs` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
