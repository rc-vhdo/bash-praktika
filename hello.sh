#1/usr/bin/env bash


if [[ -n $1 ]]; then
	name=$1
else
	read -p "Type your name: " name
fi

#read name
echo "Labas, $name"
