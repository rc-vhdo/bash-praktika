#!/usr/bin/env bash


read -p "Iveskite maksimalu skaiciu: " max

while [[ ! $max =~ ^[0-9] ]]; do
	
	echo "Ivedete ne skaiciu, bandykite dar karta"
	read -p "Iveskite maksimalu skaiciu: " max

done
for (( index = 0; index <= max; index = index + 1 )); do
		echo "vardas yra $index"
done


#for name in {1..30}; do
#	echo "vardas yra $name"
#done
