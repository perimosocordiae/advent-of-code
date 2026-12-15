#!/bin/bash
set -euo pipefail
# Usage:
#   ./day01.sh inputs/01.test
#   ./day01.sh inputs/01.full

infile=${1:-'inputs/01.full'}

# shellcheck disable=SC2016
awk_prog='
BEGIN { p = 1 }
{ p = p * $2 }
END { print "Part", part ":", p }
'
sort "$infile" | uniq -c | sort -rn | head -3  | awk -v part=1 "$awk_prog"
sort "$infile" | uniq -c | sort -n | head -3  | awk -v part=2 "$awk_prog"

