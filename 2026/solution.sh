#!/usr/bin/env bash
# Solving problem 1

[[ ${TYPE:-} == "small" ]] && INPUT_FILE="./in_small.txt" || INPUT_FILE="./in.txt"

out1=1
while read -r line; do
    ((out1 *= line))
done < <(sort "$INPUT_FILE" | uniq -c | sort -r | head -n 3 | awk '{ print $2 }')

echo "Result (part 1): $out1"

out2=1
while read -r line; do
    ((out2 *= line))
done < <(sort "$INPUT_FILE" | uniq -c | sort | head -n 3 | awk '{ print $2 }')

echo "Result (part 2): $out2"
