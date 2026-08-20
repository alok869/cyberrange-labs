#!/usr/bin/env bash
# Check a candidate flag against the stored SHA-256 digest.
set -uo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: ./verify.sh 'CR{your_answer}'" >&2
  exit 2
fi

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
expected="$(tr -d '[:space:]' < "${here}/flag.sha256")"
actual="$(printf '%s' "$1" | shasum -a 256 2>/dev/null | awk '{print $1}')"
if [[ -z "${actual}" ]]; then
  actual="$(printf '%s' "$1" | sha256sum | awk '{print $1}')"
fi

if [[ "${actual}" == "${expected}" ]]; then
  echo "CORRECT - nice work!"
  exit 0
fi
echo "Not quite. Check your answer (including the CR{...} wrapper) and try again."
exit 1
