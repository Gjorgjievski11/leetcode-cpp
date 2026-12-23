#!/usr/bin/env bash
# usage: ./new.sh 1 two-sum [cpp|c]
set -euo pipefail
cd "$(dirname "$0")"
[[ $# -ge 2 ]] || { echo "usage: $0 <number> <slug> [cpp|c]" >&2; exit 1; }

lang=${3:-cpp}
dir=$(printf 'problems/p%04d-%s' "$((10#$1))" "$2")
[[ -e $dir ]] && { echo "$dir exists" >&2; exit 1; }

case $lang in
  cpp) body='#include <algorithm>\n#include <cassert>\n#include <string>\n#include <unordered_map>\n#include <vector>\nusing namespace std;\n\nclass Solution {\npublic:\n};\n\nint main() {\n    Solution s;\n}\n' ;;
  c)   body='#include <assert.h>\n#include <stdlib.h>\n#include <string.h>\n\nint main(void) {\n}\n' ;;
  *)   echo "unknown language: $lang" >&2; exit 1 ;;
esac

mkdir -p "$dir"
printf "$body" > "$dir/solution.$lang"
echo "created $dir"
