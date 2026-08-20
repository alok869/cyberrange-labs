# Metasploit Practice — GlassFish Brute Utility

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Practice the GlassFish-style admin brute workflow against a lightweight local admin console (HTTP basic auth). No Metasploit CVE exploit — credential stuffing only.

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

- Map the Hydra/http-get workflow used in GlassFish admin brute modules.
- Recover weak admin credentials on a training console.

## Tasks

1. Brute the admin console at http://lab:8080.
2. Submit the flag from the authenticated page.

## Success criteria

- Recover glassfish1 and submit CR{***REDACTED***}.

## Tools

`hydra`, `curl`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

This is a training stand-in for GlassFish admin auth — not a CVE exploit.

</details>

<details><summary>Hint 2</summary>

Username admin; password is in passwords.txt.

</details>

<details><summary>Hint 3</summary>

hydra -l admin -P passwords.txt lab http-get / -s 8080

</details>

<details><summary>Hint 4</summary>

curl -u admin:<password> http://lab:8080/

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
hydra -l admin -P /challenges/basics-glassfish-brute/passwords.txt lab http-get / -s 8080
```

</details>

---

<sub>Lab ID: `basics-glassfish-brute` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
