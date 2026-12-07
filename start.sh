#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

NAME=urbit
IMAGE=urbit:local
VOLUME=urbit-data

container system start

if container ls -q | grep -Fxq "$NAME"; then
    exit 0
elif container ls -a -q | grep -Fxq "$NAME"; then
    container start "$NAME"
else
    container build -t "$IMAGE" .

    container volume inspect "$VOLUME" >/dev/null 2>&1 ||
        container volume create "$VOLUME"

    container run -dit \
        --name "$NAME" \
        --cpus 2 \
        --memory 3G \
        -p 127.0.0.1:8080:8080 \
        -v "$VOLUME:/data" \
        "$IMAGE"
fi
