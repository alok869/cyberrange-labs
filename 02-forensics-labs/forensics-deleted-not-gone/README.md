# Deleted but Not Gone

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Carve a deleted file from a tiny FAT12 disk image with sleuthkit/strings.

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

- List file system entries including deleted ones.
- Recover content that survives deletion.

## Tasks

1. Inspect disk.img with fls/strings.
2. Recover the deleted flag file contents.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`fls`, `icat`, `strings`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

fls -r disk.img may show deleted entries with *.

</details>

<details><summary>Hint 2</summary>

strings -a disk.img often still contains the flag.

</details>

<details><summary>Hint 3</summary>

icat can extract by inode when fls lists one.

</details>

<details><summary>Hint 4</summary>

Deletion unlinks metadata more than it wipes clusters.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
strings -a /challenges/forensics-deleted-not-gone/disk.img | grep CR{
```

</details>

---

<sub>Lab ID: `forensics-deleted-not-gone` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
