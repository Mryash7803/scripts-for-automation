#!/bin/bash
# Script to start an EC2 instance
INSTANCE_ID="i-xxxxxxxxxxxx"
REGION="ap-south-1"

echo "Starting EC2 instance $INSTANCE_ID..."
aws ec2 start-instances --instance-ids $INSTANCE_ID --region $REGION

if [ $? -eq 0 ]; then
  echo "Instance $INSTANCE_ID started successfully."
else
  echo "Failed to start instance $INSTANCE_ID."
fi
