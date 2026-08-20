#!/usr/bin/env bash
# Toolbox entrypoint.
#
# Artifact-based labs mount their challenge.tar.gz read-only and set
# CHALLENGE_DIR. We unpack it into a writable location on every start so the
# learner can extract archives, carve files and generally make a mess without
# ever dirtying the git working tree. `docker compose restart toolbox` resets
# the lab to a pristine copy.
set -euo pipefail

src=/opt/challenge-src/challenge.tar.gz

if [[ -n "${CHALLENGE_DIR:-}" && -f "${src}" ]]; then
  mkdir -p "${CHALLENGE_DIR}"
  tar xzf "${src}" -C "${CHALLENGE_DIR}"
  chmod -R u+rwX "${CHALLENGE_DIR}" 2>/dev/null || true
fi

exec "$@"
