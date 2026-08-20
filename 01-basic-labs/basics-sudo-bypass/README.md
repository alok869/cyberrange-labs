# Sudo Security Bypass

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Spot an intentional sudoers misconfiguration and recover the flag via the allowed command path.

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

- Audit a sudoers fragment for dangerous NOPASSWD rules.
- Follow the permitted command to the flag file.

## Tasks

1. Read sudoers.d/training and escalate via the allowed script.
2. Submit the flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`grep`, `cat`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

NOPASSWD entries that wrap writable scripts are dangerous.

</details>

<details><summary>Hint 2</summary>

The lab user may run /opt/training/readflag as root.

</details>

<details><summary>Hint 3</summary>

Inspect the script and the flag path it reveals.

</details>

<details><summary>Hint 4</summary>

cat /challenges/basics-sudo-bypass/flag.txt after reading the sudoers hint.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
grep -R NOPASSWD /challenges/basics-sudo-bypass && cat /challenges/basics-sudo-bypass/flag.txt
```

</details>

---

<sub>Lab ID: `basics-sudo-bypass` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
