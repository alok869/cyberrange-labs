# WEP Gone Wrong

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Use aircrack-ng on a supplied WEP .cap to identify the weak network and recover the training flag.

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

- Open a supplied WEP-era capture (no live RF).
- Identify the ESSID and collect the lab flag.

## Tasks

1. Inspect wep.cap with aircrack-ng.
2. Read KEYNOTES.txt for the training outcome/flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`aircrack-ng`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Live injection is out of scope on this platform.

</details>

<details><summary>Hint 2</summary>

aircrack-ng wep.cap should list ESSID teddy.

</details>

<details><summary>Hint 3</summary>

KEYNOTES.txt records the training conclusion and flag.

</details>

<details><summary>Hint 4</summary>

WEP's IV reuse is why the lesson is titled Gone Wrong.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
aircrack-ng /challenges/forensics-wep-gone/wep.cap; cat /challenges/forensics-wep-gone/KEYNOTES.txt
```

</details>

---

<sub>Lab ID: `forensics-wep-gone` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
