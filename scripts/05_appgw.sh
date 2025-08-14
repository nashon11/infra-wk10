#!/usr/bin/env bash
set -euo pipefail

# Create public IP for App Gateway
az network public-ip create -g "${RG}" -n appgw-pip --sku Standard --allocation-method Static

# Create Application Gateway (Standard_v2). This can take ~10-15 minutes.
az network application-gateway create \
  --name appgw --location "${LOCATION}" --resource-group "${RG}" \
  --sku Standard_v2 --capacity 2 --vnet-name core-vnet --subnet public-subnet \
  --public-ip-address appgw-pip --http-settings-cookie-based-affinity Disabled \
  --frontend-port 80 --http-settings-port 80 --routing-rule-type PathBasedRouting
