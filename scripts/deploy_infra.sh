#!/usr/bin/env bash
set -euo pipefail

# Simple orchestrator: calls the numbered scripts
# Export or pass env vars: RG, LOCATION, SUBSCRIPTION_ID
: "${RG:?set RG env var (resource group)}"
: "${LOCATION:?set LOCATION env var}"
: "${SUBSCRIPTION_ID:?set SUBSCRIPTION_ID env var}"

echo "Using RG=$RG LOCATION=$LOCATION SUBSCRIPTION_ID=$SUBSCRIPTION_ID"

./scripts/00_create_rg.sh
./scripts/01_network.sh
./scripts/02_nsg.sh
./scripts/03_vms.sh
./scripts/04_internal_lb.sh
./scripts/05_appgw.sh
./scripts/06_storage_private_endpoint.sh
./scripts/07_vpn.sh

echo "Infra deploy finished (check Azure Portal)."
