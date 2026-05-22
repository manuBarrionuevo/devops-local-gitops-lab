#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="devops-lab"
IMAGE_NAME="devops-local-gitops-app:1.0.0"

echo "Loading image ${IMAGE_NAME} into Kind cluster ${CLUSTER_NAME}"
kind load docker-image "${IMAGE_NAME}" --name "${CLUSTER_NAME}"

echo "Image loaded successfully"
