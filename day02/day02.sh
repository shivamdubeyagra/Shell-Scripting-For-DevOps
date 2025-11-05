#!/bin/bash

#this is the day02
<< comment
anyting here will not excuted echo "hello"
comment

name="Shivam"
echo "Name is $name, and data is$(date)"
echo "Enter the Name:"

read -p "Enter your name" username
echo "You Entered $username"
echo "You args: $0 $1 $2 $1"
