# QR / Barcode Trail

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Recover a flag from a QR-trail training image (metadata payload + optional zbar).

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

- Extract a QR/barcode trail payload from a still image.
- Submit the recovered flag.

## Tasks

1. Inspect trail.png.
2. Recover the QRPayload / flag text.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`exiftool`, `strings`, `zbarimg`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

exiftool trail.png and look for QRPayload.

</details>

<details><summary>Hint 2</summary>

strings -a trail.png is sufficient in this training pack.

</details>

<details><summary>Hint 3</summary>

zbarimg may also read an embedded code if present.

</details>

<details><summary>Hint 4</summary>

The flag format is CR{...}.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
exiftool /challenges/forensics-qr-trail/trail.png | grep -i qr
```

</details>

---

<sub>Lab ID: `forensics-qr-trail` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
