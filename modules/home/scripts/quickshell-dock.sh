#!/usr/bin/env bash

set -u

if ! command -v qs >/dev/null 2>&1; then
    echo "qs (Quickshell) no está en PATH" >&2
    exit 1
fi

while true; do
    if ! pgrep -f '^(/[^ ]*/)?quickshell( .*)? -c dock( |$)' >/dev/null 2>&1; then
        qs -c dock
    fi
    sleep 2
done
