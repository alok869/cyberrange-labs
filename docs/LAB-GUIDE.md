# Lab Guide - How to use a lab end-to-end

This walk-through uses the Gobuster recon lab as an example, but the same
steps apply to every lab in this repository.

## 1. Build the toolbox (one time)

```bash
cd cyberrange-labs
docker build -t cyberrange/toolbox:latest ./toolbox
```

Skip this if you have already built the toolbox for another lab.

## 2. Enter the lab directory

```bash
cd 03-recon-labs/basics-gobuster-dirs
```

Read the lab's `README.md` for its objectives, tasks, and hints.

## 3. Start the lab

```bash
docker compose up -d
```

This starts:
- The **target** (vulnerable service) - reachable from the toolbox as `lab`.
- The **toolbox** - your attack shell, on the same Docker network.

Check status:

```bash
docker compose ps
```

## 4. Get your attack shell

```bash
docker compose exec toolbox bash
```

You are now inside the toolbox, on the same network as the target. The target
is always reachable at the hostname `lab`:

```bash
curl http://lab:8080/
```

From your host machine, exposed ports are mapped to `localhost` (see the
lab's README for the exact port).

## 5. Solve the lab

Follow the Tasks and Hints in the lab's README. For the Gobuster example:

```bash
gobuster dir -u http://lab:8080 -w /challenges/basics-gobuster-dirs/wordlist.txt
curl http://lab:8080/secret/flag.txt
```

## 6. Verify your flag

Flags are stored only as SHA-256 digests in this repository. Check your
answer without leaving the lab directory:

```bash
./verify.sh 'CR{your_answer_here}'
```

You can also verify from anywhere using the helper script:

```bash
../../scripts/verify-flag.sh . 'CR{your_answer_here}'
```

## 7. Reset the lab

To restart the target and toolbox from scratch (clears any changes you made
inside the containers):

```bash
docker compose restart
```

To reset artifact-based challenge files specifically, restart the toolbox:

```bash
docker compose restart toolbox
```

## 8. Clean up

When you are done:

```bash
docker compose down -v
```

This stops and removes all containers, networks, and volumes for the lab.
