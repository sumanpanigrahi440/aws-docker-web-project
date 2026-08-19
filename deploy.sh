#!/bin/bash

set -e

echo "===================================="
echo " AWS Docker Web Application Deploy "
echo "===================================="

echo ""
echo "Pulling latest code..."

git pull origin main

echo ""
echo "Stopping old containers..."

docker compose down

echo ""
echo "Building application..."

docker compose build --no-cache

echo ""
echo "Starting application..."

docker compose up -d

echo ""
echo "Running containers:"

docker ps

echo ""
echo "Testing application..."

curl -I http://localhost

echo ""
echo "===================================="
echo " Deployment Successful"
echo "===================================="