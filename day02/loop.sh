#!/bin/bash

for ((num=1; num<=5; num++));
do
	#mkdir  "demo$num"
	rm -r  "demo$num"
done
num=0

while (($num <5))
do
	echo "lol"
	((num=num+1));
done

