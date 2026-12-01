# Linux & Bash Fundamentals Notes

## What `sys_info.sh` Covers
- `set -euo pipefail`: fails fast on errors, unset variables, or failed pipeline steps.
- `${1:-80}`: reads the first command-line argument as the disk warning threshold, defaulting to `80`.
- `[[ "$DISK_THRESHOLD" =~ ^[0-9]+$ ]]`: validates that the threshold is a positive whole number before comparing it.
- Exit codes: `0` means healthy/success, `1` means disk threshold warning triggered, and `2` means invalid input.
