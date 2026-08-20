#!/usr/bin/env bash
# Start a lab: cd into its directory and bring up its compose stack.
# Usage: scripts/start-lab.sh <lab-dir>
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
echo "Starting lab in ${labdir} ..."
docker compose up -d
docker compose ps
echo
echo "Get your attack shell:  docker compose exec toolbox bash"
