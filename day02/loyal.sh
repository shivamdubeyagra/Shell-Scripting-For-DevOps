#!/bin/bash

<< disclaimer
This is just for infogtaiment purpose
disclaimer

function is_loyal() {

read -p "$1 is loyal:" bandi

if [[ $bandi == "daya" ]];
then
	echo "loyal"
elif [[ $bandi -ge 110 ]];
then
	echo "babita"
else
	echo "not loyal"
fi
}
is_loyal "jetha"
