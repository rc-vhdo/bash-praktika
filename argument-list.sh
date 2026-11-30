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
	echo "Error: nera argumentu. Naudojimas: './argument-list.sh a b c'"
	exit 2
fi
process-indexed "$@"
