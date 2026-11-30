#!/usr/bin/env bash

process-indexed() {
	local list=("$@")
	local IFS=,


#	for item in $"{list[@]}"; do
#		echo "$item"
#	done

	echo "$# arguments: ${list[*]}"
}



if [[ $# -eq 0 ]]; then
	echo "Error: nera argumentu. Naudojimas: $0 <commands|indexed> <argumentas>"
	exit 2
fi


process-commands () {
	echo "$# komandos:"

	local list=("$@")
	
	for i in "${!list[@]}"; do
		echo "${list[$i]}:"
		${list[$i]}
	done
	
}


cmd=$1
shift

case $cmd in
	commands) 
		echo "pasirinktas commands rezimas"
		process-commands $@
		;;
	indexed) 
		echo "pasirinktas indexed rezimas"
		process-indexed $@
		;;
esac



