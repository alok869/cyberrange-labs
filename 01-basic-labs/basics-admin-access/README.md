# Admin Access

![easy](https://img.shields.io/badge/difficulty-easy-3fb950) ![category](https://img.shields.io/badge/category-basics-1f6feb)

Brute-force HTTP basic authentication on a tiny admin portal using Hydra and a short password list.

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

- Recognize HTTP basic authentication.
- Recover a weak admin password with a bounded Hydra run.

## Tasks

1. Confirm the portal at http://lab:8080 returns 401 without credentials.
2. Brute-force user admin with passwords.txt and read the flag.

## Success criteria

- Authenticate as admin and submit CR{***REDACTED***}.

## Tools

`hydra`, `curl`

All of these are preinstalled in the toolbox image unless noted in
[docs/TOOLBOX.md](../../docs/TOOLBOX.md).

## Hints

<details><summary>Hint 1</summary>

Unauthenticated requests should return HTTP 401.

</details>

<details><summary>Hint 2</summary>

Username is admin; only the password is unknown.

</details>

<details><summary>Hint 3</summary>

Try: hydra -l admin -P passwords.txt lab http-get / -s 8080

</details>

<details><summary>Hint 4</summary>

curl -u admin:<password> http://lab:8080/ should reveal the flag.

</details>

## Submitting your flag

Flags are **not** stored in this repo in plaintext. Check your answer:

```bash
./verify.sh 'CR{your_answer_here}'
```

<details><summary><b>Spoiler:</b> solution approach (click to reveal)</summary>

```
hydra -l admin -P /challenges/basics-admin-access/passwords.txt lab http-get / -s 8080
```

</details>

---

<sub>Lab ID: `basics-admin-access` · Part of the [CyberRange](https://github.com/) lab collection.</sub>
