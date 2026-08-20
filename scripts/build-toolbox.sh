#!/usr/bin/env bash
# Build the shared CyberRange toolbox image.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${here}/.." && pwd)"

echo "Building cyberrange/toolbox:latest from ${root}/toolbox ..."
docker build -t cyberrange/toolbox:latest "${root}/toolbox"
echo "Done. Image: cyberrange/toolbox:latest"
