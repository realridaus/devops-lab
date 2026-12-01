#!/usr/bin/env bash
set -euo pipefail

DISK_THRESHOLD="${1:-80}"

if ! [[ "$DISK_THRESHOLD" =~ ^[0-9]+$ ]]; then
  echo "Error: Disk threshold must be a whole number (got '$DISK_THRESHOLD')" >&2
  exit 2
fi

echo "=== System Info ==="
echo "Hostname: $(hostname)"
echo "OS:       $(uname -s) $(uname -r)"
echo "Uptime:   $(uptime -p)"

echo ""
echo "=== Memory (MB) ==="
free -m

echo ""
echo "=== Disk Usage ==="
df -h /

echo ""
echo "=== IP Address ==="
hostname -I || ip -4 addr show scope global | awk '/inet / {print $2}'

echo ""
echo "=== Health Check ==="
DISK_USAGE=$(df -h / | awk 'NR==2 {gsub("%", "", $5); print $5}')

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
  echo "WARNING: Root disk usage is at ${DISK_USAGE}% (threshold: ${DISK_THRESHOLD}%)"
  exit 1
else
  echo "OK: Root disk usage is healthy at ${DISK_USAGE}% (threshold: ${DISK_THRESHOLD}%)"
fi
