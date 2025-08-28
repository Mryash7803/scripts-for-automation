#!/bin/bash
# Script to build and push Docker image
IMAGE_NAME=$1
TAG=$2

if [ -z "$IMAGE_NAME" ] || [ -z "$TAG" ]; then
  echo "Usage: $0 <image_name> <tag>"
  exit 1
fi

echo "Building Docker image $IMAGE_NAME:$TAG"
docker build -t $IMAGE_NAME:$TAG .

if [ $? -eq 0 ]; then
  echo "Pushing Docker image to Docker Hub..."
  docker push $IMAGE_NAME:$TAG
else
  echo "Docker build failed."
fi
