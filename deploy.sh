#!/usr/bin/env bash
set -euo pipefail

IMAGE="0imbn7v6rkw/db-postgres"
NAME="pg"

# get image
docker pull "$IMAGE"

# remove old container if exists
docker rm -f "$NAME" >/dev/null 2>&1 || true

docker run -d \
  --name "$NAME" \
  -p 5544:5432 \
  --restart unless-stopped \
  -v "pgdata:/var/lib/postgresql" \
  "$IMAGE"
