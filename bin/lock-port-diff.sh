#!/bin/sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && quiet=1
changed=$(grep -E '^\+.*(lock|port)' || true)
active=$(ss -tlnH 2>/dev/null | awk '{print $4}' | sed 's/.*://' | sort -u)
if [ -n "$changed" ] && [ -n "$active" ]; then
  [ "$quiet" -eq 0 ] && printf 'port_diff=%s\n' "$active" >&2
  exit 1
fi