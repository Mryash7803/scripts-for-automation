#!/bin/bash
# Script to backup local files to AWS S3
LOCAL_PATH=$1
S3_BUCKET=$2

if [ -z "$LOCAL_PATH" ] || [ -z "$S3_BUCKET" ]; then
  echo "Usage: $0 <local_path> <s3_bucket_name>"
  exit 1
fi

echo "Uploading $LOCAL_PATH to s3://$S3_BUCKET/"
aws s3 cp --recursive $LOCAL_PATH s3://$S3_BUCKET/

if [ $? -eq 0 ]; then
  echo "Backup completed successfully."
else
  echo "Backup failed."
fi
