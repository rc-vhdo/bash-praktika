#!/usr/bin/env bash

if [[ -n $@ ]]; then
	name=$@
else
	read -p "Iveskite savo varda " name
fi

greet () {
	local n=$@
	for n in $@; do
		echo "Labas, $n !"
	done
}

greet $name

