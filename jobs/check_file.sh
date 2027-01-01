#!/usr/bin/env bash
set -euo pipefail

# Print one line with date, time and message
log() {
  echo "$(date '+%F %T') $*"
}

# Exactly one argument is required
if [[ $# -ne 1 ]]; then
  log "USAGE: $0 <file_path>" >&2
  exit 2
fi

file="$1"

# Must be a regular file with content
if [[ ! -f "$file" || ! -s "$file" ]]; then
  log "FAILED: missing or empty: $file" >&2
  exit 1
fi

log "OK: file arrived: $file"
exit 0
