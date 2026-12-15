#!/bin/bash
set -euo pipefail
# Usage:
#   ./day02.sh inputs/02.test
#   ./day02.sh inputs/02.full

infile=${1:-'inputs/02.full'}

# shellcheck disable=SC2016
awk_prog='
BEGIN { pos = 0 }
{ d = $1 - (pos % 6); if (d<1) { d+=6; } pos += d; }
END { print "Part", part ":", pos }
'
tr <"$infile" 'oygbvr' '123456' | grep -o . | awk -v part=1 "$awk_prog"

tr <"$infile" 'oygbvr' '123456' | grep -o . | sort -nr | awk -v part=2 "$awk_prog"