# Mapping Wireless Access Points

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Map SSIDs/BSSIDs from a supplied 802.11 .cap (no live RF).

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

- List networks visible in an offline wireless capture.
- Identify the training ESSID.

## Tasks

1. Run aircrack-ng on scan.cap.
2. Recover the ESSID and submit the lab flag from NOTES.txt.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`aircrack-ng`, `tcpdump`, `tshark`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

No live monitor mode is required — use the supplied .cap.

</details>

<details><summary>Hint 2</summary>

aircrack-ng scan.cap lists BSSID/ESSID.

</details>

<details><summary>Hint 3</summary>

The training ESSID is teddy.

</details>

<details><summary>Hint 4</summary>

NOTES.txt ties the ESSID to the flag.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
aircrack-ng /challenges/forensics-wifi-aps/scan.cap | tee /tmp/aps.txt; grep -F 'CR{' /challenges/forensics-wifi-aps/NOTES.txt
```

</details>

---

<sub>Lab ID: `forensics-wifi-aps` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
