# Recon Labs

2 labs.

| Lab | Difficulty | Description |
| --- | --- | --- |
| [DNS Recon Mission](./basics-dns-recon/) | `easy` | Analyze a local zone dump and resolver hints to recover a hidden training record. |
| [Bruteforce Hidden Files and Directories](./basics-gobuster-dirs/) | `easy` | Enumerate a tiny local web root with Gobuster and recover a flag from a hidden directory. |

## Running any lab in this track

```bash
cd 03-recon-labs/<lab-slug>
docker compose up -d
docker compose exec toolbox bash
```

See the [root README](../README.md) for first-time setup.
