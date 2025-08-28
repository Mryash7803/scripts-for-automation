#!/bin/bash
# Script to rotate and clean logs
LOG_DIR=$1
DAYS=$2

if [ -z "$LOG_DIR" ] || [ -z "$DAYS" ]; then
  echo "Usage: $0 <log_directory> <days_to_keep>"
  exit 1
fi

echo "Rotating logs in $LOG_DIR older than $DAYS days..."
find $LOG_DIR -type f -mtime +$DAYS -exec rm -f {} \;

echo "Log rotation complete."
