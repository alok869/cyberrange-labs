# Timeline Lite

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Build a simple timeline from file mtimes and a log snippet to find the flag event.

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

- Order evidence by mtime.
- Correlate with a simple log.

## Tasks

1. Inspect evidence/ and events.log.
2. Find the flagged event.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`ls`, `stat`, `grep`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

ls -lt evidence/

</details>

<details><summary>Hint 2</summary>

Compare timestamps with events.log

</details>

<details><summary>Hint 3</summary>

The suspicious event line contains the flag.

</details>

<details><summary>Hint 4</summary>

grep CR{ events.log

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
grep -F 'CR{' /challenges/forensics-timeline-lite/events.log
```

</details>

---

<sub>Lab ID: `forensics-timeline-lite` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
