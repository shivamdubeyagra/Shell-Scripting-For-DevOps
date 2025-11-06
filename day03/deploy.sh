#!/bin/bash

: <<'task'
	Deploy a Django app
	and handle the code for errors
task

#set -e #for immediate error 

code_clone(){
	echo "Cloning the Django app..."
	git clone git@github.com:shivamdubeyagra/django-notes-app.git
}

install_requirements(){
	echo "Installing dependencies..."
	sudo apt-get install docker.io nginx -y
}

required_restarts(){
	sudo chown $USER /var/run/docker.sock
	sudo systemctl enable docker
	sudo systemctl enable nginx
	sudo systemctl restart docker
}

deploy(){
	cd django-notes-app  
	docker build -t notes-app .
	docker run -d -p 8000:8000 notes-app:latest
}

echo "********** DEPLOYEMNT STARTED **********"

if ! code_clone; then
	echo "the code directory already exists changing to django-notes-app"
	cd django-notes-app
fi

if ! install_requirements; then
	echo "Installation failed"
	exit 1
fi

if ! required_restarts; then
	echo "System fault identified"
	exit 1
fi

if ! deploy; then
	echo "Deployment Failed mailing to admin"
fi

echo "********** DEPLOYEMNT DONE  **********"
