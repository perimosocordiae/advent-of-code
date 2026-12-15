#!/bin/bash
set -euo pipefail
# Usage:
#   ./day03.sh inputs/03.test
#   ./day03.sh inputs/03.full

infile=${1:-'inputs/03.full'}

# Define coordinates of '#' characters in the input file
coords=$(rg --column -o '#' "$infile" | awk -F: '{ print $1, $2 }')

# For each coord, check if it is part of a square by looking for following
# coords on the same row to get the side length, then checking if the 
# corresponding coords exist on the n + side row to form a square.
while read -r coord; do
    row=$(echo "$coord" | awk '{ print $1 }')
    col=$(echo "$coord" | awk '{ print $2 }')
    # Look for following coords on the same row to determine side length
    for next_col in $(awk -v r="$row" -v c="$col" '$1==r && $2>c { print $2 }' <<< "$coords"); do
        side=$((next_col - col))
        # Check if the corresponding coords exist on the n + side row
        if awk -v r="$row" -v c="$col" -v s="$side" '$1==r+s && $2==c { found=1 } END { exit !found }' <<< "$coords"; then
            if awk -v r="$row" -v c="$col" -v s="$side" '$1==r+s && $2==c+s { found=1 } END { exit !found }' <<< "$coords"; then
                echo "Square found at row $row, col $col with side $side"
            fi
        fi
    done
done <<< "$coords" | wc -l