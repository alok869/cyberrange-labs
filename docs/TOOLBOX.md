# Toolbox Image

The toolbox is a single shared attacker/analysis image used by **every** lab
in this repository. Build it once and reuse it everywhere:

```bash
docker build -t cyberrange/toolbox:latest ./toolbox
```

## Base

- `kalilinux/kali-last-release` (Debian-based, Kali rolling).
- A targeted package list (not the `kali-linux-default` meta-package) keeps the
  image around 1.5 GB instead of 4 GB.

## Installed tools

### Network / reconnaissance
- `nmap` - port and service scanning
- `gobuster` - directory/file/DNS brute-forcing
- `masscan` - fast port scanning
- `netcat-openbsd` - the Swiss-army knife
- `socat` - relay/proxy
- `dnsutils` - dig, nslookup, host
- `whois`

### Web / HTTP
- `curl`
- `wget`
- `sqlmap` - automated SQL injection
- `nikto` - web server scanner
- `dirb` - directory brute-forcing
- `httpie`

### Password cracking
- `hashcat`
- `john` (john-the-ripper)
- `hydra` - online brute-forcing
- `hashid` - hash type identification

### Forensics / stego
- `exiftool` (libimage-exiftool-perl)
- `binwalk`
- `foremost`
- `sleuthkit` (mmls, fls, icat, ...)
- `steghide`
- `zsteg` (Ruby gem, PNG/BMP stego)
- `pngcheck`
- `poppler-utils` (pdf tools)
- `zbar-tools` (QR/barcode decoding)

### Network analysis
- `tcpdump`
- `tshark` (Wireshark CLI)

### Wireless
- `aircrack-ng`

### Languages / build
- `python3`, `python3-pip`, `python3-requests`
- `ruby`, `ruby-dev`
- `gcc`, `make`
- `default-jre-headless`

### Misc
- `jq`
- `unzip`, `unrar`, `p7zip-full`
- `git`
- `xxd`, `file`, `tree`

## Entrypoint

The entrypoint (`toolbox/entrypoint.sh`) handles artifact-based labs:

- If `CHALLENGE_DIR` is set and `/opt/challenge-src/challenge.tar.gz` exists,
  the archive is unpacked into `$CHALLENGE_DIR` on every container start.
- This keeps the git working tree clean while giving the learner a writable
  copy of the challenge files at runtime.
- `docker compose restart toolbox` resets the challenge to a pristine copy.

## Shell helpers

The image sets a colored prompt and a few aliases:

- `ll` = `ls -lah`
- `ports` = `ss -tlnp` (or `netstat -tlnp`)

## Rebuilding after tool updates

```bash
docker build --no-cache -t cyberrange/toolbox:latest ./toolbox
```
