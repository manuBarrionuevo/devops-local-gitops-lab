#!/usr/bin/env bash
set -euo pipefail

echo "Testing Node.js app locally"
cd app
npm install
npm test

echo "Building Docker image"
docker build -t devops-local-gitops-app:1.0.0 .

echo "Local test completed successfully"
