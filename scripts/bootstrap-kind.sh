#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="devops-lab"

if ! command -v kind >/dev/null 2>&1; then
  echo "ERROR: kind is not installed"
  exit 1
fi

if ! command -v kubectl >/dev/null 2>&1; then
  echo "ERROR: kubectl is not installed"
  exit 1
fi

if kind get clusters | grep -q "^${CLUSTER_NAME}$"; then
  echo "Kind cluster ${CLUSTER_NAME} already exists"
else
  echo "Creating Kind cluster ${CLUSTER_NAME}"
  kind create cluster --name "${CLUSTER_NAME}"
fi

kubectl cluster-info --context "kind-${CLUSTER_NAME}"
kubectl get nodes
