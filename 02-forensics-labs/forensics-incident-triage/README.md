# Incident Triage Desk

![medium](https://img.shields.io/badge/difficulty-medium-d29922) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Chain a tiny PCAP + hash + stego image to recover one final flag.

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

- Pivot across three evidence types in one session.
- Combine findings into the final flag.

## Tasks

1. Extract a password hint from starter.pcap.
2. Crack hash.txt and open the stego image comment.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`tshark`, `hashcat`, `exiftool`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

DNS TXT in the PCAP holds the hash password.

</details>

<details><summary>Hint 2</summary>

Crack hash.txt (SHA-256) with that password list.

</details>

<details><summary>Hint 3</summary>

The cracked password opens the story on evidence.png via exiftool Comment.

</details>

<details><summary>Hint 4</summary>

The Comment is the final flag.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
tshark -r /challenges/forensics-incident-triage/starter.pcap -Y dns -T fields -e dns.txt; hashcat --potfile-disable -m 1400 -a 0 /challenges/forensics-incident-triage/hash.txt /challenges/forensics-incident-triage/words.txt; exiftool /challenges/forensics-incident-triage/evidence.png
```

</details>

---

<sub>Lab ID: `forensics-incident-triage` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
