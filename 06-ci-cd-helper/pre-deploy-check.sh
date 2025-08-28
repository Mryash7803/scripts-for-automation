#!/bin/bash
# Script to perform pre-deployment checks

echo "Checking Git branch..."
BRANCH=$(git rev-parse --abbrev-ref HEAD)
if [ "$BRANCH" != "main" ]; then
  echo "❌ Not on main branch!"
  exit 1
fi
echo "✔️ On branch: $BRANCH"

echo "Running tests..."
if npm test; then
  echo "✔️ Tests passed"
else
  echo "❌ Tests failed"
  exit 1
fi

echo "Running lint..."
if npm run lint; then
  echo "✔️ Lint clean"
else
  echo "❌ Lint issues found"
  exit 1
fi

echo "✅ Pre-deployment checks passed"
