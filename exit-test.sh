#!/usr/bin/env bash

# skriptas blogai paleistas
if [[ $# != 2 ]]; then
	echo "naudojimas: ./dalyba.sh <skaicius> <skaicius>" >&2
	exit 2 
fi

# Klaida, kai dalyba is nulio
if [[ $2 == 0 ]]; then
	echo "Negalima dalinti is nulio"
	exit
fi

# Rezultato skaiciavimas kai nera klaidos
echo $(($1 / $2))
