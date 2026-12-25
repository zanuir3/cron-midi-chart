#!/usr/bin/env sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && quiet=1
[ "$quiet" -eq 0 ] && printf "hour count\n"
awk '$1 ~ /^[0-9]+$/ {c[$2]++} END {for (h in c) {printf "%02d ", h; for (i=0;i<c[h];i++) printf "#"; printf "\n"}}' | sort