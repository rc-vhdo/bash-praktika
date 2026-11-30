#!/usr/bin/env bash

process-commands () {
	echo "$# komandos:"

	local list=("$@")
	
	for i in "${!list[@]}"; do
		echo "${list[$i]}:"
		${list[$i]}
	done
	
}

if [[ $# -eq 0 ]]; then
	echo "Error: nera argumentu. Naudojimo instrukcija: './run-commands whoami pwd'" >&2
	exit 2
fi


process-commands "$@"
