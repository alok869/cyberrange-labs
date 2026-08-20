# Low-Bandwidth Web Server Attack

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Learn the Slowloris concept safely against a tiny local training endpoint that only accepts a rate-limited demo request.

---

## Quick start

```bash
docker compose up -d          # start the lab
docker compose exec toolbox bash   # get your attack shell
```

From your host the target is exposed on:

- <http://localhost:8080>  (container port `8080`)

From inside the toolbox use the hostname `lab`, e.g. `curl http://lab:8080/`.

When you're done:

```bash
docker compose down -v
```

## Objectives

- Understand incomplete-header connection exhaustion as a concept.
- Complete the rate-limited training demo to recover the flag.

## Tasks

1. Read CONCEPT.txt under /challenges/basics-slowloris-concept.
2. Hit the /demo/flag.txt training endpoint (safe, rate-limited).

## Success criteria

- Submit CR{***REDACTED***}.

## Tools

`curl`, `python3`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

This lab teaches the concept only — do not attack external hosts.

</details>

<details><summary>Hint 2</summary>

The training server exposes /demo/flag.txt for the safe path.

</details>

<details><summary>Hint 3</summary>

curl http://lab:8080/demo/flag.txt

</details>

<details><summary>Hint 4</summary>

CONCEPT.txt explains why incomplete headers matter.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
curl -fsS http://lab:8080/demo/flag.txt
```

</details>

---

<sub>Lab ID: `basics-slowloris-concept` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
