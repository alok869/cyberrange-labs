# Event Log Peek

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Parse an exported Windows event log (text/XML) and recover the flag event.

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

- Search exported EVTX/text for suspicious events.
- Recover the flag from Event ID notes.

## Tasks

1. Inspect security_export.xml.
2. Find the flagged logon/event note.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`grep`, `python3`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Full EVTX binaries are omitted; use the XML export.

</details>

<details><summary>Hint 2</summary>

grep -i flag security_export.xml

</details>

<details><summary>Hint 3</summary>

Look near EventID 4624/4625 training notes.

</details>

<details><summary>Hint 4</summary>

The flag is inside a Message element.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
grep -F 'CR{' /challenges/forensics-evtx-peek/security_export.xml
```

</details>

---

<sub>Lab ID: `forensics-evtx-peek` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
