#!/usr/bin/env sh
set -eu
dry=0
[ "${1:-}" = "-n" ] && { dry=1; shift; }
while IFS= read -r dev; do
  [ -z "$dev" ] && continue
  [ "$dry" -eq 1 ] && { printf "dry-run %s\n" "$dev"; continue; }
  pct=$(nvme smart-log "$dev" | awk '/available_spare[^_]/ {gsub(/%/,"",$3); print $3}')
  printf "%-12s %s (%s%%)\n" "$dev" "$(printf '%*s' "$((pct/10))" '' | tr ' ' '#')" "$pct"
done < "$1"