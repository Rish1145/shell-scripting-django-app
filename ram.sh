!/bin/bash
#this is begginig

clone(){
      echo"clonning repo"
      git clone https://github.com/LondheShubham153/django-notes-app.git
      cd django-notes-app
}
install(){
      echo "installing"
      sudo apt-get update
      sudo apt-get install docker.io nginx -y
}
restart(){
      echo"restarting"
      sudo chown $USER /var/run/docker.sock
      sudo systemctl enable docker
      sudo systemctl enable nginx
      sudo systemctl restart docker
}
deploy(){
    echo "deploying"
    docker stop notes-app-container 2>/dev/null || true
    docker rm notes-app-container 2>/dev/null || true

    docker build -t notes-app .
    # Adding the explicit command to run the server
    docker run -d --name notes-app-container -p 8000:8000 notes-app:latest python3 manage.py runserver 0.0.0.0:8000
}
echo"****************************************************************"
clone
install
if ! restart;then
	exit 1
fi
deploy
echo"&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&&"
