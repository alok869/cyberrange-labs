# Advanced Labs

6 labs.

| Lab | Difficulty | Description |
| --- | --- | --- |
| [metabase CVE-2021-41277](./metabase-cve-2021-41277/) | `hard` | # Metabase Pre-Auth Local File Inclusion (CVE-2021-41277) |
| [n8n CVE-2025-68613](./n8n-cve-2025-68613/) | `hard` | # n8n Expression Sandbox Escape to RCE (CVE-2025-68613) |
| [openfire CVE-2023-32315](./openfire-cve-2023-32315/) | `hard` | # Openfire Admin Console Authentication Bypass (CVE-2023-32315) |
| [react CVE-2025-55182](./react-cve-2025-55182/) | `hard` | # React Server Components Flight Protocol Deserialization RCE (CVE-2025-55182) |
| [showdoc: CNVD-2020-26585](./showdoc-cnvd-2020-26585/) | `hard` | # ShowDoc Unauthenticated File Upload and Remote Code Execution (CNVD-2020-26585) |
| [webmin CVE-2019-15107](./webmin-cve-2019-15107/) | `hard` | # Webmin Pre-Auth Remote Code Execution (CVE-2019-15107) |

## Running any lab in this track

```bash
cd 05-advanced-labs/<lab-slug>
docker compose up -d
docker compose exec toolbox bash
```

See the [root README](../README.md) for first-time setup.
