#!/usr/bin/env bash

if (($# == 0)); then
	echo "naudojimas: $0 <vardas|komanda> <argumentas>" >&2
	echo "pvz: $0 vardas \"vardenis pavardenis\"" >&2
	exit 2
fi

vardas () {
	local v
	for v in "$@"; do
		echo "Labas, $v!"
	done
}

cmd=$1
shift

case "$cmd" in
	vardas|komanda)
		if (($# == 0)); then
			echo "naudojimas: $0 $cmd <argumentas>" >&2
			exit 2
		fi
		;;

	*) 
		echo "nezinomas pasirinkimas: $cmd" >&2
		exit 1
		;;
esac

case "$cmd" in
	vardas) vardas "$@" ;;
	komanda) echo "pasirinktas komandos rezimas" ;;
esac
