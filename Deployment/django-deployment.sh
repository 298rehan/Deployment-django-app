#!/bin/bash

clone() {
	git clone https://github.com/LondheShubham153/django-notes-app.git
}
installing-requirements() {
	sudo apt-get install docker.io
	sudo apt-get install nginx

}
required-restarts() {
	sudo chown $USER /var/run/docker.sock
	sudo systemctl enable docker
	sudo systemctl enable nginx
	sudo systemctl restart docker
}
deploy() {
	docker build -t notes-app .
	docker run --env-file .env -d -p 8000:8000 notes-app:latest
}

if ! clone; then
	echo "Repo Already Exists"
	cd django-notes-app
fi
if ! installing-requirements; then 
	echo "Requirements Already Installed"
	exit 1
fi
if ! required-restarts; then 
	echo "System have an Issue"
	exit 1
fi 
deploy
