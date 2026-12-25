#!/bin/bash
set -e

# Find any running container using port 5000
EXISTING_CONTAINERS=$(docker ps -q --filter "publish=5000")

if [ -n "$EXISTING_CONTAINERS" ]; then
    echo "Stopping and removing container(s): $EXISTING_CONTAINERS"
    docker rm -f $EXISTING_CONTAINERS
else
    echo "No running container found on port 5000."
fi
