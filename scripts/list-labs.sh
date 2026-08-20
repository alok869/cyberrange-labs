#!/usr/bin/env bash
# List every lab in the repository with its category.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${here}/.." && pwd)"

printf '%-22s %-40s %s\n' "CATEGORY" "LAB SLUG" "DIFFICULTY"
printf '%-22s %-40s %s\n' "--------" "--------" "----------"

for catdir in "${root}"/0*-labs; do
  [[ -d "${catdir}" ]] || continue
  cat="$(basename "${catdir}")"
  for labdir in "${catdir}"/*/; do
    [[ -d "${labdir}" ]] || continue
    slug="$(basename "${labdir}")"
    diff="?"
    if [[ -f "${labdir}README.md" ]]; then
      # difficulty badge looks like: ![easy](https://img.shields.io/badge/difficulty-easy-...)
      diff="$(grep -m1 -oE 'difficulty-(easy|medium|hard)' "${labdir}README.md" | cut -d- -f2 || true)"
      [[ -z "${diff}" ]] && diff="?"
    fi
    printf '%-22s %-40s %s\n' "${cat}" "${slug}" "${diff}"
  done
done
