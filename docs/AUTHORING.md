# Authoring a New Lab

Each lab is a self-contained directory with a predictable structure.

## Required files

```
<lab-slug>/
├── README.md            # human-facing lab description
├── docker-compose.yml   # target(s) + toolbox
├── flag.sha256          # SHA-256 of the real flag, hex, no newline
└── verify.sh            # checks a candidate against flag.sha256
```

## Optional files

```
├── challenge.tar.gz     # runtime challenge artifacts (artifact-based labs)
```

## docker-compose.yml template

```yaml
services:
  target:
    image: <vulnerable-image>
    container_name: <slug>-target
    ports:
      - "8080:8080"            # map to host if the lab is web-based
    networks:
      labnet:
        aliases: [lab]         # toolbox reaches target as "lab"
    restart: unless-stopped

  toolbox:
    image: cyberrange/toolbox:latest
    build:
      context: ../../toolbox
    container_name: <slug>-toolbox
    hostname: toolbox
    working_dir: /work
    volumes:
      - ./work:/work
    networks: [labnet]
    command: ["sleep", "infinity"]
    stdin_open: true
    tty: true

networks:
  labnet:
    driver: bridge
```

## Artifact-based labs

If the lab needs challenge files (wordlists, evidence images, etc.):

1. Build the challenge tree locally.
2. `tar czf challenge.tar.gz -C <challenge-root> .`
3. In `docker-compose.yml`, mount the archive read-only and set `CHALLENGE_DIR`:

```yaml
  toolbox:
    volumes:
      - ./challenge.tar.gz:/opt/challenge-src/challenge.tar.gz:ro
      - ./work:/work
    environment:
      CHALLENGE_DIR: /challenges/<slug>
```

The toolbox entrypoint unpacks the archive into `$CHALLENGE_DIR` on every
start, so `docker compose restart toolbox` resets the challenge.

## Generating flag.sha256

```bash
printf '%s' 'CR{the_real_flag}' | shasum -a 256 | awk '{print $1}' > flag.sha256
```

Make sure there is **no trailing newline** in the hash file. The `verify.sh`
script strips whitespace before comparing.

## verify.sh

Copy `verify.sh` from any existing lab - they are identical. It:

1. Reads `flag.sha256` from its own directory.
2. Hashes the candidate with SHA-256.
3. Prints `CORRECT - nice work!` on a match, otherwise `Not quite.`

## README.md sections

A good lab README includes:

- Title + difficulty/category badges.
- **Quick start** - the `docker compose up` / `exec` commands.
- **Objectives** - what the learner should achieve.
- **Tasks** - numbered steps.
- **Success criteria** - what counts as solved.
- **Tools** - which toolbox tools are relevant.
- **Hints** - inside `<details>` spoilers.
- **Submitting your flag** - the `./verify.sh` command.
- **Solution sketch** - inside a `<details>` spoiler.

## Rules

- **Never** commit a plaintext flag. Only `flag.sha256`.
- **Never** reference private registries. Use public Docker Hub images or
  buildable Dockerfiles.
- The target must be reachable from the toolbox as `lab`.
- Every lab must work with `docker compose up -d` alone (after the toolbox is
  built).
