#!/usr/bin/env bash

if [[ ! -f vardai.txt ]]; then
	echo "Error: nera failo vardai.txt" >&2
	exit 1
else
	while read -r line; do
		echo "Perskaityta $line"
	done<vardai.txt
fi
