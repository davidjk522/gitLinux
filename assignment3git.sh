#!/bin/sh
if [ "$#" -ne 2 ]; then
    echo "Invalid Input"
    exit 1
fi
if ! echo "$1" | grep -qE '^[1-9][0-9]*$' || ! echo "$2" | grep -qE '^[1-9][0->
    echo "Input must be greater than 0"
    exit 1
fi
r=$1
col=$2
for i in $(seq 1 "$r"); do
    for j in $(seq 1 "$col"); do
        product=$(expr $i \* $j)
        printf "%s*%s=%-4s" "$i" "$j" "$product"
    done
    echo ""
done

