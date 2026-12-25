#! /bin/bash
set -e

# PUll the Docker iamge from Docker hub
docker pull gauravshelke4622/simple-python-flask-app

# Run the image
docker run -d -p 5000:5000 gauravshelke4622/simple-python-flask-app