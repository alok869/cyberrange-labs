# Packet Analysis with Tcpdump

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Read a supplied HTTP capture with tcpdump and recover cleartext basic-auth credentials that encode the flag.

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

- Inspect an offline PCAP with tcpdump ASCII output.
- Spot HTTP Authorization headers carrying training credentials.

## Tasks

1. Read http-auth.pcap with tcpdump -A.
2. Decode the basic-auth material and submit the flag.

## Success criteria

- Recover CR{***REDACTED***} from the capture.

## Tools

`tcpdump`, `tshark`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

No live interface is required; use -r on the file.

</details>

<details><summary>Hint 2</summary>

ASCII mode (-A) makes HTTP headers readable.

</details>

<details><summary>Hint 3</summary>

Look for an Authorization: Basic header.

</details>

<details><summary>Hint 4</summary>

Base64-decode the token to reveal user:password where password is the flag.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
tcpdump -nn -A -r /challenges/forensics-tcpdump-starter/http-auth.pcap | grep -i Authorization && cat flag.txt
```

</details>

---

<sub>Lab ID: `forensics-tcpdump-starter` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
