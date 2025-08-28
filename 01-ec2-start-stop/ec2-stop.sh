#!/bin/bash
# Script to stop an EC2 instance
INSTANCE_ID="i-xxxxxxxxxxxx"
REGION="ap-south-1"

echo "Stopping EC2 instance $INSTANCE_ID..."
aws ec2 stop-instances --instance-ids $INSTANCE_ID --region $REGION

if [ $? -eq 0 ]; then
  echo "Instance $INSTANCE_ID stopped successfully."
else
  echo "Failed to stop instance $INSTANCE_ID."
fi
