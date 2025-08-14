#!/usr/bin/env bash
set -euo pipefail

# Create cluster (using AKS as example)
az aks create \
  --resource-group "${RG}" \
  --name "wk10-cluster" \
  --node-count 3 \
  --enable-addons monitoring \
  --enable-managed-identity \
  --generate-ssh-keys

# Get credentials
az aks get-credentials \
  --resource-group "${RG}" \
  --name "wk10-cluster" \
  --overwrite-existing
