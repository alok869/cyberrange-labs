#!/usr/bin/env bash
# Stop and remove a lab's containers, networks, and volumes.
# Usage: scripts/stop-lab.sh <lab-dir>
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: $0 <lab-dir>   (e.g. 03-recon-labs/basics-gobuster-dirs)" >&2
  exit 2
fi

labdir="$1"
if [[ ! -f "${labdir}/docker-compose.yml" ]]; then
  echo "error: no docker-compose.yml in ${labdir}" >&2
  exit 1
fi

cd "${labdir}"
echo "Stopping lab in ${labdir} ..."
docker compose down -v
echo "Done."
