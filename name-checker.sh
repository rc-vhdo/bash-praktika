#!/usr/bin/env bash

hello () {
	local name=$1
	echo "Labas, $name"
}

bye () {
	local name=$1
	echo "Viso gero, $name"
}


for name in $@; do
	if [[ $name == [dD]* || $name == [bB]* ]]; then 
		hello $name
	else
		bye $name
	fi
done


