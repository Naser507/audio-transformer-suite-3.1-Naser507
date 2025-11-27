#!/bin/bash

echo "Stopping all containers..."
docker stop $(docker ps -aq) 2>/dev/null

echo "Removing all containers..."
docker rm $(docker ps -aq) 2>/dev/null

echo "Removing old images..."
docker rmi audio-transformer-suite:latest 2>/dev/null

echo "Building new Docker image..."
docker build -t audio-transformer-suite .

echo "Running container on port 5000..."
docker run -d --name ats-container \
    --network ats-network \
    -p 5000:5000 \
    audio-transformer-suite
