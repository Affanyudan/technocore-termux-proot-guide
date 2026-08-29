#!/bin/bash

ROOM="$1"
TEXT="$2"

if [ -z "$ROOM" ] || [ -z "$TEXT" ]; then
    echo 'Usage: ./say.sh <room> "pesan"'
    exit 1
fi

if [ ! -f "identity.json" ]; then
    echo "identity.json tidak ditemukan!"
    exit 1
fi

SEED=$(python3 -c 'import json; print(json.load(open("identity.json"))["seed"])')

if [ -z "$SEED" ]; then
    echo "Seed tidak ditemukan!"
    exit 1
fi

echo "Mengirim pesan ke room: $ROOM"

python3 sign.py say \
    --seed "$SEED" \
    "$ROOM" \
    1 \
    "$TEXT"
