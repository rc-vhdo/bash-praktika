#!/usr/bin/env bash

array=(vienas du trys "laba diena")
echo "0: ${array[0]}"
echo "1: ${array[1]}"
echo "2: ${array[2]}"
echo "3: ${array[3]}"
echo "-1: ${array[-1]}"
echo "-2: ${array[-2]}"
idx=2
echo "idx: ${array[$idx]}"
echo "idx: ${array[idx]}"
echo "@: ${array[@]}"
echo "*: ${array[*]}"

echo "elementu: ${#array[@]}"

IFS=,
for item in "${array[*]}"; do
	echo "item is: $item"
done

for item in "${array[@]}"; do
	echo "item is: $item"
done

for item in ${array[@]}; do
	echo "item is: $item"
done
