# EXIF Story

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Recover a narrative flag from JPEG/PNG metadata.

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

- Treat EXIF/PNG text as evidence.
- Extract the story flag from metadata.

## Tasks

1. Inspect story.jpg under /challenges/forensics-exif-story.
2. Submit the embedded flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`exiftool`, `strings`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

exiftool story.jpg

</details>

<details><summary>Hint 2</summary>

Look at Comment / Description fields.

</details>

<details><summary>Hint 3</summary>

strings -a story.jpg is a fine fallback.

</details>

<details><summary>Hint 4</summary>

The flag looks like CR{...}.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
exiftool /challenges/forensics-exif-story/story.jpg | grep -i comment
```

</details>

---

<sub>Lab ID: `forensics-exif-story` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
