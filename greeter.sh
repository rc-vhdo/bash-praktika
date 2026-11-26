#!/usr/bin/env bash

greet () {	
	local name =$1
	echo "Labas, $name sveikas prisijunges prie musu komandos!"
	return 33
}

for name in $@; do
	greet "$name"
done

echo $?
