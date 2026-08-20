# Tshark Starter Pack

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Filter a deterministic packet capture and extract a DNS TXT answer.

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

- Open a PCAP without live capture privileges.
- Select DNS fields with tshark.

## Tasks

1. Inspect starter.pcap.
2. Extract the DNS TXT answer and submit it.

## Success criteria

- Recover CR{***REDACTED***} from the supplied capture.

## Tools

`tshark`, `tcpdump`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

This is an offline capture; no network access is required.

</details>

<details><summary>Hint 2</summary>

Start with tshark -r starter.pcap.

</details>

<details><summary>Hint 3</summary>

Apply the display filter dns.

</details>

<details><summary>Hint 4</summary>

Print only TXT answers with -T fields -e dns.txt.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
tshark -r /challenges/forensics-tshark-starter/starter.pcap -Y dns -T fields -e dns.txt
```

</details>

---

<sub>Lab ID: `forensics-tshark-starter` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
