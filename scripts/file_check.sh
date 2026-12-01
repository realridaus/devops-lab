#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-README.md}"

if [ -e "$TARGET" ]; then
  echo "FOUND: '$TARGET' exists."
  exit 0
else
  echo "MISSING: '$TARGET' does not exist." >&2
  exit 1
fi
