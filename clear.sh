#!/bin/bash

sudo docker stop $(sudo docker ps -aq) 2>/dev/null
sudo docker rm -f $(sudo docker ps -aq) 2>/dev/null
sudo rmi -f $(sudo docker images -aq) 2>/dev/null
sudo docker volume rm -f $(sudo docker volume ls -q) 2>/dev/null
sudo docker network prune -f
sudo docker image prune -a -f
sudo docker volume prune -f
sudo docker system prune -a -f --volumes
