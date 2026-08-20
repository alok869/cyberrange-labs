# Forensics Labs

20 labs.

| Lab | Difficulty | Description |
| --- | --- | --- |
| [Binwalk Treasure](./forensics-binwalk-treasure/) | `easy` | Use binwalk/foremost to find a ZIP hidden behind a JPEG cover. |
| [Deleted but Not Gone](./forensics-deleted-not-gone/) | `easy` | Carve a deleted file from a tiny FAT12 disk image with sleuthkit/strings. |
| [Disk Image First Steps](./forensics-disk-first/) | `easy` | Triage a tiny training disk image with file/strings and locate the flag file. |
| [DNS in the PCAP](./forensics-dns-pcap/) | `easy` | Filter DNS queries/answers in a supplied PCAP and recover the flag from a TXT record. |
| [Event Log Peek](./forensics-evtx-peek/) | `easy` | Parse an exported Windows event log (text/XML) and recover the flag event. |
| [EXIF Story](./forensics-exif-story/) | `easy` | Recover a narrative flag from JPEG/PNG metadata. |
| [HTTP Credentials in Cleartext](./forensics-http-creds/) | `easy` | Find cleartext HTTP basic-auth credentials in a PCAP and recover the flag. |
| [Extract Files from PCAP](./forensics-pcap-extract/) | `easy` | Carve an HTTP file transfer from a PCAP and recover the embedded flag. |
| [Polyglot File](./forensics-polyglot/) | `easy` | Triage a GIF/ZIP polyglot and recover the flag from the ZIP view. |
| [QR / Barcode Trail](./forensics-qr-trail/) | `easy` | Recover a flag from a QR-trail training image (metadata payload + optional zbar). |
| [Packet Analysis with Tcpdump](./forensics-tcpdump-starter/) | `easy` | Read a supplied HTTP capture with tcpdump and recover cleartext basic-auth credentials that encode the flag. |
| [Timeline Lite](./forensics-timeline-lite/) | `easy` | Build a simple timeline from file mtimes and a log snippet to find the flag event. |
| [Tshark Starter Pack](./forensics-tshark-starter/) | `easy` | Filter a deterministic packet capture and extract a DNS TXT answer. |
| [Volatility Starter — Hashdump](./forensics-vol-hashdump/) | `easy` | Read a canned hashdump export and crack the short local account password. |
| [Volatility Starter — Process List](./forensics-vol-pslist/) | `easy` | Analyze a canned Volatility pslist export (small dump alternative) to find the malicious process flag. |
| [WEP Gone Wrong](./forensics-wep-gone/) | `easy` | Use aircrack-ng on a supplied WEP .cap to identify the weak network and recover the training flag. |
| [Mapping Wireless Access Points](./forensics-wifi-aps/) | `easy` | Map SSIDs/BSSIDs from a supplied 802.11 .cap (no live RF). |
| [Wi-Fi Protection Explained](./forensics-wifi-explained/) | `easy` | Answer a WPA/WEP concept quiz using a supplied capture and lesson sheet. |
| [Forensics Exam Warmup](./forensics-exam-warmup/) | `medium` | Three mini-tasks in one session: strings ELF, DNS PCAP TXT, and PNG comment. |
| [Incident Triage Desk](./forensics-incident-triage/) | `medium` | Chain a tiny PCAP + hash + stego image to recover one final flag. |

## Running any lab in this track

```bash
cd 02-forensics-labs/<lab-slug>
docker compose up -d
docker compose exec toolbox bash
```

See the [root README](../README.md) for first-time setup.
