#!/bin/bash

set -e

BACKUP_DIR="/tmp/aws-web-backup"
DATE=$(date +"%Y-%m-%d-%H-%M-%S")

echo "===================================="
echo " AWS Web Application Backup"
echo "===================================="

echo "Creating backup directory..."

rm -rf "$BACKUP_DIR"

mkdir -p "$BACKUP_DIR"

echo "Copying application files..."

cp index.html "$BACKUP_DIR/"
cp Dockerfile "$BACKUP_DIR/"
cp docker-compose.yml "$BACKUP_DIR/"
cp nginx.conf "$BACKUP_DIR/"

echo "Creating backup archive..."

tar -czf "aws-web-backup-$DATE.tar.gz" "$BACKUP_DIR"

echo ""
echo "Backup created:"
echo "aws-web-backup-$DATE.tar.gz"

echo ""
echo "S3 upload will be configured after AWS setup."

echo "===================================="
echo " Backup Completed"
echo "===================================="