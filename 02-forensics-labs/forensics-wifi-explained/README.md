# Wi-Fi Protection Explained

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Answer a WPA/WEP concept quiz using a supplied capture and lesson sheet.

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

- Differentiate WEP vs WPA from training notes and a .cap.
- Recover the quiz flag.

## Tasks

1. Read LESSON.txt and inspect quiz.cap.
2. Submit the flag from ANSWERS.txt after confirming the ESSID.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`aircrack-ng`, `cat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

WEP is legacy and broken; WPA2/3 are modern.

</details>

<details><summary>Hint 2</summary>

aircrack-ng quiz.cap shows the training network.

</details>

<details><summary>Hint 3</summary>

ANSWERS.txt contains the flag once you confirm the ESSID.

</details>

<details><summary>Hint 4</summary>

This is concept training — no live RF.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
aircrack-ng /challenges/forensics-wifi-explained/quiz.cap; cat /challenges/forensics-wifi-explained/ANSWERS.txt
```

</details>

---

<sub>Lab ID: `forensics-wifi-explained` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
