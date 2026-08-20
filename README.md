# CyberRange Labs

A collection of **100 offline-runnable cybersecurity labs** packaged as
Docker Compose projects. Each lab is self-contained: clone the repo, build the
toolbox once, then `docker compose up` any lab.

> These labs are the public, student-runnable export of the
> [CyberRange](https://exams.nsdglobal.org) training platform. They are
> intended for self-study, classroom use, and CTF practice.

## Categories

| # | Directory              | Labs | Contents                                         |
|---|------------------------|------|--------------------------------------------------|
| 1 | `01-basic-labs/`       | 28   | Foundational offensive/defensive exercises       |
| 2 | `02-forensics-labs/`   | 20   | Disk, memory, log, network, and stego forensics  |
| 3 | `03-recon-labs/`       | 2    | Enumeration and discovery drills                 |
| 4 | `04-pentesting-labs/`  | 44   | Easy & medium CVE-based exploitation labs        |
| 5 | `05-advanced-labs/`    | 6    | Hard CVE-based exploitation labs                 |

## Quick start

### Prerequisites

- Docker 20.10+ with the Compose v2 plugin (`docker compose`).
- ~5 GB free disk for the toolbox image + lab images.
- A POSIX shell (bash/zsh) for the helper scripts.

> **Apple Silicon (M1/M2/M3) users:** Most vulnerable target images are
> built for `linux/amd64`. Docker Desktop will emulate them automatically,
> but if a lab fails to start, force the platform:
> ```bash
> export DOCKER_DEFAULT_PLATFORM=linux/amd64
> docker compose up -d
> ```

### 1. Build the toolbox (one time)

Every lab reuses a single shared attacker/analysis image. Build it once:

```bash
docker build -t cyberrange/toolbox:latest ./toolbox
```

This takes ~10 minutes and produces a ~1.5 GB Kali-based image with
`nmap`, `gobuster`, `hashcat`, `john`, `tshark`, `exiftool`, `hydra`,
`binwalk`, `steghide`, `aircrack-ng`, and many more. See
[docs/TOOLBOX.md](docs/TOOLBOX.md) for the full tool list.

### 2. Run a lab

```bash
cd 03-recon-labs/basics-gobuster-dirs
docker compose up -d                 # start the target + toolbox
docker compose exec toolbox bash     # get your attack shell
```

From inside the toolbox the target is always reachable at the hostname `lab`:

```bash
curl http://lab:8080/
```

From the host machine the target's exposed ports are mapped to `localhost`
(see each lab's README for the exact port).

### 3. Verify your flag

Flags are **never** stored in plaintext in this repository. Each lab ships a
`flag.sha256` digest and a `verify.sh` script:

```bash
./verify.sh 'CR{your_answer_here}'
# -> CORRECT - nice work!     (or)     Not quite. Try again.
```

### 4. Reset / clean up

```bash
docker compose down -v        # stop and remove containers + volumes
docker compose up -d          # fresh start
```

## Helper scripts

```bash
scripts/build-toolbox.sh              # build the shared toolbox image
scripts/list-labs.sh                  # list every lab with its category
scripts/start-lab.sh <lab-dir>        # cd into a lab and bring it up
scripts/stop-lab.sh <lab-dir>         # stop and remove a lab's containers
scripts/verify-flag.sh <lab-dir> 'CR{...}'   # verify a flag from anywhere
```

## Repository layout

```
cyberrange-labs/
├── 01-basic-labs/        # 28 labs
├── 02-forensics-labs/    # 20 labs
├── 03-recon-labs/        # 2 labs
├── 04-pentesting-labs/   # 44 CVE labs (easy + medium)
├── 05-advanced-labs/     # 6 CVE labs (hard)
├── toolbox/              # shared attacker/analysis image
│   ├── Dockerfile
│   └── entrypoint.sh
├── scripts/              # convenience shell helpers
├── docs/                 # toolbox reference, lab authoring guide
├── README.md
└── LICENSE
```

Each lab directory follows the same shape:

```
<lab-slug>/
├── README.md            # objectives, tasks, hints, solution sketch
├── docker-compose.yml   # target(s) + toolbox on a shared network
├── flag.sha256          # SHA-256 of the real flag
├── verify.sh            # local flag checker
└── challenge.tar.gz     # (artifact-based labs only) runtime challenge files
```

## Documentation

- [docs/TOOLBOX.md](docs/TOOLBOX.md) - toolbox image contents and tool list.
- [docs/LAB-GUIDE.md](docs/LAB-GUIDE.md) - how to use a lab end-to-end.
- [docs/AUTHORING.md](docs/AUTHORING.md) - how to add a new lab.

## Safety & responsible use

These labs intentionally contain **vulnerable software**. Run them **only** on
your own machine, inside Docker containers, on an isolated network. Never
expose lab ports to the public internet. The authors are not responsible for
misuse. See [docs/SAFETY.md](docs/SAFETY.md).

## License

MIT - see [LICENSE](LICENSE). Individual vulnerable target images retain their
upstream licenses (e.g. the [Vulhub](https://github.com/vulhub/vulhub)
project).
