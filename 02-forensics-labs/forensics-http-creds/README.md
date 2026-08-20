# HTTP Credentials in Cleartext

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-forensics-1f6feb)

Find cleartext HTTP basic-auth credentials in a PCAP and recover the flag.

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

- Locate Authorization headers in HTTP traffic.
- Base64-decode cleartext credentials.

## Tasks

1. Inspect http-creds.pcap.
2. Decode basic-auth and submit the flag.

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`tcpdump`, `tshark`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

tcpdump -nn -A -r http-creds.pcap

</details>

<details><summary>Hint 2</summary>

Look for Authorization: Basic

</details>

<details><summary>Hint 3</summary>

base64 -d the token; password is the flag.

</details>

<details><summary>Hint 4</summary>

tshark can also print http.authorization

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
tcpdump -nn -A -r /challenges/forensics-http-creds/http-creds.pcap | grep -i Authorization && cat flag.txt
```

</details>

---

<sub>Lab ID: `forensics-http-creds` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
