# DNS in the PCAP

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Filter DNS queries/answers in a supplied PCAP and recover the flag from a TXT record.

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

- Apply DNS display filters.
- Extract TXT answers from an offline capture.

## Tasks

1. Open dns-evidence.pcap.
2. Recover the TXT flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`tshark`, `tcpdump`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

tshark -r dns-evidence.pcap -Y dns

</details>

<details><summary>Hint 2</summary>

Print TXT with -T fields -e dns.txt

</details>

<details><summary>Hint 3</summary>

No live capture privileges are required.

</details>

<details><summary>Hint 4</summary>

The flag is the TXT payload.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
tshark -r /challenges/forensics-dns-pcap/dns-evidence.pcap -Y dns -T fields -e dns.txt
```

</details>

---

<sub>Lab ID: `forensics-dns-pcap` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
