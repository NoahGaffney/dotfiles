#!/usr/bin/env bash
set -euo pipefail

# Change this to your Proxmox URL (include https:// and :8006 if needed)
URL="https://100.123.196.34:8006/"

# Launch in a NEW Firefox window
firefox --new-window "$URL" >/dev/null 2>&1 &
