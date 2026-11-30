#!/usr/bin/env bash

words=$(grep d /usr/share/dict/words)

i=0

#for word in $words; do
#	echo "$word"
#	((i++))
#done

while read -r word; do
	echo "$word"
	((i++))
done <<< "$words"

echo "found $i words"
