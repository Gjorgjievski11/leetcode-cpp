#!/usr/bin/env bash
# usage: ./run.sh [problem-dir]
set -euo pipefail
shopt -s nullglob
cd "$(dirname "$0")"
mkdir -p build
flags=(-Wall -Wextra -g -fsanitize=address,undefined)

if [[ $# -gt 0 ]]; then dirs=("$1"); else dirs=(problems/*/); fi

for d in "${dirs[@]}"; do
  d=${d%/}
  out=build/${d##*/}
  if [[ -f $d/solution.cpp ]]; then g++ -std=c++20 "${flags[@]}" "$d/solution.cpp" -o "$out"
  elif [[ -f $d/solution.c ]]; then gcc -std=c17 "${flags[@]}" "$d/solution.c" -o "$out"
  else echo "no solution in $d" >&2; exit 1
  fi
  "./$out" && echo "ok ${d##*/}"
done
