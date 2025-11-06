#!/bin/bash

create_directory() {
	mkdir demo
}
if ! create_directory; then
	echo "folder is present exit"
	exit 1
fi
echo 'Hello'


