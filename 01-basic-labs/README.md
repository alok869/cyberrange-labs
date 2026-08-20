# Basic Labs

28 labs.

| Lab | Difficulty | Description |
| --- | --- | --- |
| [Admin Access](./basics-admin-access/) | `easy` | Brute-force HTTP basic authentication on a tiny admin portal using Hydra and a short password list. |
| [Bcrypt Challenge](./basics-bcrypt-challenge/) | `easy` | Crack a low-cost bcrypt hash with a tiny wordlist (CPU-friendly cost). |
| [Binary Insight](./basics-binary-insight/) | `easy` | Use file, strings, and xxd to triage a tiny deterministic ELF artifact. |
| [User Password Aging Audit](./basics-chage-audit/) | `easy` | Audit a mocked /etc/shadow + chage report to find the stale training account and its flag. |
| [Course Registration Access](./basics-course-register/) | `easy` | Brute-force a weak course-registration HTTP basic-auth portal with Hydra. |
| [Common User Passwords Profiler](./basics-cupp-profiler/) | `easy` | Build a tiny CUPP-style wordlist from a user profile, then crack a SHA-256 hash. |
| [BSDiCrypt / DES Crypt Break](./basics-des-crypt/) | `easy` | Crack a legacy descrypt (/etc/passwd-style) hash with john or hashcat. |
| [Dictionary Attack](./basics-dict-attack/) | `easy` | HTTP basic-auth dictionary attack against a trainee portal using Hydra. |
| [Metasploit Practice — GlassFish Brute Utility](./basics-glassfish-brute/) | `easy` | Practice the GlassFish-style admin brute workflow against a lightweight local admin console (HTTP basic aut... |
| [Hashcat - sha512](./basics-hashcat-sha512/) | `easy` | Second SHA-512 drill: crack a different unsalted digest with Hashcat mode 1700. |
| [LM Hash Challenge](./basics-lm-challenge/) | `easy` | Second LM drill with a different short training password. |
| [LM Hash Reveal](./basics-lm-reveal/) | `easy` | Crack a legacy Windows LM hash and notice the 7-character split behaviour. |
| [MD4 Crack Challenge](./basics-md4-crack/) | `easy` | Crack a raw MD4 digest with Hashcat mode 900. |
| [Crack NTLM with Hashcat](./basics-ntlm-hashcat/) | `easy` | Recover a Windows NTLM hash using Hashcat mode 1000 and a tiny training wordlist. |
| [PDF Password Crack](./basics-pdf-crack/) | `easy` | An evidence PDF was bagged inside a password-protected ZIP — crack the container and recover the flag from ... |
| [Crack the RAR File Hash](./basics-rar-starter/) | `easy` | Use John the Ripper against a pre-extracted RAR5 hash from a password-protected training archive. |
| [RIPEMD-160 Breakthrough](./basics-ripemd160/) | `easy` | Crack a RIPEMD-160 digest with Hashcat mode 6000. |
| [Cracking SHA1 with Hashcat](./basics-sha1-hashcat/) | `easy` | Recover a raw SHA-1 password digest using Hashcat mode 100. |
| [Hashcat - sha256](./basics-sha256-hashcat/) | `easy` | Crack a raw SHA-256 digest with Hashcat mode 1400 and a tiny wordlist. |
| [SHA-384 Hash Hack](./basics-sha384-hack/) | `easy` | Identify and crack a raw SHA-384 digest (Hashcat mode 10800). |
| [Crack the SHA512 Hash](./basics-sha512-starter/) | `easy` | Identify and crack an unsalted SHA-512 digest with a deliberately small wordlist. |
| [Low-Bandwidth Web Server Attack](./basics-slowloris-concept/) | `easy` | Learn the Slowloris concept safely against a tiny local training endpoint that only accepts a rate-limited ... |
| [SOS Code Uncovered](./basics-sos-morse/) | `easy` | Decode a Morse training message from a text transcript to recover the flag. |
| [Stego Starter Pack](./basics-steghide-starter/) | `easy` | Extract a passphrase-protected payload from a WAV cover using steghide. |
| [Grew Up On the Streets](./basics-stego-streets/) | `easy` | Inspect a PNG for embedded metadata and recover a flag hidden in a text chunk. |
| [Sudo Security Bypass](./basics-sudo-bypass/) | `easy` | Spot an intentional sudoers misconfiguration and recover the flag via the allowed command path. |
| [ZIP Dictionary Attack](./basics-zip-dict/) | `easy` | Recover a password-protected ZIP with a tiny training wordlist. |
| [Hash Hunter](./basics-hash-hunter/) | `medium` | Identify an unknown hash type first, then crack it with the matching Hashcat mode. |

## Running any lab in this track

```bash
cd 01-basic-labs/<lab-slug>
docker compose up -d
docker compose exec toolbox bash
```

See the [root README](../README.md) for first-time setup.
