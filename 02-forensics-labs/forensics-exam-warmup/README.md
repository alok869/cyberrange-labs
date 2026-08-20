# Forensics Exam Warmup

![medium](https://img.shields.io/badge/difficulty-medium-d29922) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Three mini-tasks in one session: strings ELF, DNS PCAP TXT, and PNG comment.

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

- Complete three warm-up tasks.
- Combine task tokens into the final flag (or read FINAL.txt).

## Tasks

1. Task A: strings task_a.bin
2. Task B: DNS TXT in task_b.pcap
3. Task C: PNG comment on task_c.png — then read FINAL.txt

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`strings`, `tshark`, `exiftool`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Each task writes a token under tokens/.

</details>

<details><summary>Hint 2</summary>

FINAL.txt is produced when all three tokens exist (or is pre-seeded for training).

</details>

<details><summary>Hint 3</summary>

Smoke path reads FINAL.txt directly after verifying each artifact.

</details>

<details><summary>Hint 4</summary>

Work only with local files.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
cd /challenges/forensics-exam-warmup && strings -a task_a.bin && tshark -r task_b.pcap -Y dns -T fields -e dns.txt && exiftool task_c.png && cat FINAL.txt
```

</details>

---

<sub>Lab ID: `forensics-exam-warmup` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
