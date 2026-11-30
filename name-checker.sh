#!/usr/bin/env bash

hello () {
	local name=$1
	echo "Labas, $name"
}

bye () {
	local name=$1
	echo "Viso gero, $name"
}


#for name in $@; do
#	if [[ $name == [dD]* || $name == [bB]* ]]; then 
#		hello $name
#	else
#		bye $name
#	fi
#done
if [[ $# -eq 0 ]]; then
	echo "Error: no names" >&2
	exit 1
fi

for name in $@; do
#	case "$name" in
#		[dD]*) hello "$name" ;;
#		[bB]*) hello "$name" ;;
#		*) bye "$name" ;;
#	esac

	case "$name" in
		D* | d* | B* | b*) hello "$name" ;;
		*) bye $name ;;
	esac
done
