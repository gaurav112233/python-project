#!/bin/bash
set -e

# Find the container ID of the currently running app
CONTAINER_ID=$(docker ps -q --filter "ancestor=gauravshelke4622/simple-python-flask-app")

# Stop and remove the container if it is running
if [ -n "$CONTAINER_ID" ]; then
    echo "Stopping container $CONTAINER_ID..."
    docker stop "$CONTAINER_ID"
    docker rm "$CONTAINER_ID"
else
    echo "No running container found."
fi