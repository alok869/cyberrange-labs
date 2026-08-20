#!/usr/bin/env bash
# Verify a flag from anywhere.
# Usage: scripts/verify-flag.sh <lab-dir> 'CR{your_answer}'
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "usage: $0 <lab-dir> 'CR{your_answer}'" >&2
  exit 2
fi

labdir="$1"
flag="$2"

if [[ ! -f "${labdir}/verify.sh" ]]; then
  echo "error: no verify.sh in ${labdir}" >&2
  exit 1
fi

bash "${labdir}/verify.sh" "${flag}"
