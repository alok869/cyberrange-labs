# Safety & Responsible Use

## These labs are deliberately vulnerable

Every lab in this repository runs software with **known security
vulnerabilities**. That is the entire point - you learn by exploiting them in
a controlled environment.

## Run only locally

- Run labs **only** on your own machine.
- Run labs **only** inside Docker containers.
- Run labs **only** on an isolated Docker network (each lab creates its own
  `labnet` bridge network - do not connect it to other networks).
- **Never** expose lab ports to the public internet. The `ports:` mappings in
  `docker-compose.yml` bind to `localhost` only by default; do not change
  them to `0.0.0.0` or `::` unless you understand the risk.

## Clean up after each lab

```bash
docker compose down -v
```

This removes containers, networks, and volumes so vulnerable services are not
left running in the background.

## Legal

- These labs are for **education and authorized practice only**.
- Do not use the techniques practiced here against systems you do not own or
  do not have explicit written permission to test.
- The authors and maintainers of this repository are not responsible for any
  misuse or damage caused by applying these techniques outside the lab
  environment.

## Flags

Each lab stores its flag only as a SHA-256 digest (`flag.sha256`) in the
repository's tracked files. The `verify.sh` script lets you check an answer
without ever revealing the real flag.

The `challenge.tar.gz` archives (present on artifact-based labs) do contain
the real flag embedded inside challenge files — this is necessary for the lab
to be runnable offline. A determined learner could extract an archive and
search for the flag without solving the lab, but that defeats the purpose.
These are educational exercises, not competitive CTFs.

## Responsible disclosure

The CVE-based labs draw from public vulnerability databases and the
[Vulhub](https://github.com/vulhub/vulhub) project, which exists to make
known vulnerabilities reproducible for defensive learning. If you discover a
new vulnerability, follow responsible disclosure practices - report it to the
vendor, not to this repository.
