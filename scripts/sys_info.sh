#!/usr/bin/env bash
set -euo pipefail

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
