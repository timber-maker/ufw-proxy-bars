#!/bin/sh
set -eu
trap 'exit 0' PIPE
awk '{c[$1]++} END {
  for (k in c) {
    printf "%-8s ", k
    for (i=0; i<c[k]; i++) printf "#"
    printf "\n"
  }
}'