# Grew Up On the Streets

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Inspect a PNG for embedded metadata and recover a flag hidden in a text chunk.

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

- Treat image metadata as an evidence source.
- Extract PNG textual chunks that carry a training flag.

## Tasks

1. Inspect streets.png under /challenges/basics-stego-streets.
2. Recover the embedded Comment/flag text and submit it.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`exiftool`, `pngcheck`, `strings`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

File extensions can hide useful metadata.

</details>

<details><summary>Hint 2</summary>

Start with exiftool streets.png or strings -a streets.png.

</details>

<details><summary>Hint 3</summary>

PNG tEXt chunks often survive casual viewing.

</details>

<details><summary>Hint 4</summary>

Look for a Comment field containing CR{...}.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
exiftool /challenges/basics-stego-streets/streets.png | grep -i comment
```

</details>

---

<sub>Lab ID: `basics-stego-streets` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
