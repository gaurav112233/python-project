#!/bin/bash
set -e

# Find container IDs (replace with your image/container name if running multiple apps)
CONTAINER_IDS=$(docker ps -q)

if [ -n "$CONTAINER_IDS" ]; then
  echo "Stopping running containers: $CONTAINER_IDS"
  docker stop $CONTAINER_IDS
  docker rm $CONTAINER_IDS
else
  echo "No running container found."
fi
