# Extract Files from PCAP

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Carve an HTTP file transfer from a PCAP and recover the embedded flag.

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

- Recognize file contents inside HTTP payloads.
- Extract a transferred text object from the capture.

## Tasks

1. Inspect transfer.pcap.
2. Recover the transferred flag file contents.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`tshark`, `tcpdump`, `foremost`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Start with tshark -r transfer.pcap -Y http

</details>

<details><summary>Hint 2</summary>

ASCII dump with tcpdump -A may reveal the body.

</details>

<details><summary>Hint 3</summary>

Look for CR{ in the payload.

</details>

<details><summary>Hint 4</summary>

foremost can also carve from the pcap bytes.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
tcpdump -nn -A -r /challenges/forensics-pcap-extract/transfer.pcap | grep CR{
```

</details>

---

<sub>Lab ID: `forensics-pcap-extract` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
