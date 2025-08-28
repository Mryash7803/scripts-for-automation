#!/bin/bash
# Script to check Kubernetes rollout status
DEPLOYMENT=$1
NAMESPACE=$2

if [ -z "$DEPLOYMENT" ] || [ -z "$NAMESPACE" ]; then
  echo "Usage: $0 <deployment_name> <namespace>"
  exit 1
fi

echo "Checking rollout status for deployment/$DEPLOYMENT in namespace $NAMESPACE..."
kubectl rollout status deployment/$DEPLOYMENT -n $NAMESPACE
