#!/bin/bash
set -euo pipefail
# Usage:
#   ./day02.sh inputs/02.test
#   ./day02.sh inputs/02.full

infile=${1:-'inputs/02.full'}

tr <"$infile" 'roygbv' '012345' | grep -o . | awk '
BEGIN { pos = 0 }
{ d = $1 - (pos % 6); if (d<1) { d+=6; } pos += d; }
END { print "Part 1:", pos }
'

