# Disk Image First Steps

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Triage a tiny training disk image with file/strings and locate the flag file.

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

- Classify a disk image artifact.
- Extract or strings-scan for the flag.

## Tasks

1. Inspect disk.img under /challenges/forensics-disk-first.
2. Recover flag.txt contents.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`file`, `strings`, `tar`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

file disk.img

</details>

<details><summary>Hint 2</summary>

strings -a disk.img | grep CR{

</details>

<details><summary>Hint 3</summary>

The image embeds a tar of flag.txt for training.

</details>

<details><summary>Hint 4</summary>

tar -tf / -x may work after skipping the note header.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
strings -a /challenges/forensics-disk-first/disk.img | grep CR{
```

</details>

---

<sub>Lab ID: `forensics-disk-first` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
