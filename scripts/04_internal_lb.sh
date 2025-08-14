#!/usr/bin/env bash
set -euo pipefail

az network lb create --resource-group "${RG}" --name microservice-lb --sku Standard \
  --vnet-name core-vnet --subnet vm-subnet --frontend-ip-name lb-frontend --private-ip-address 10.1.2.100

az network lb probe create -g "${RG}" --lb-name microservice-lb --name http-probe --protocol http --port 80 --path / --interval 15 --threshold 4

az network lb rule create -g "${RG}" --lb-name microservice-lb --name http-rule --protocol Tcp --frontend-port 80 --backend-port 80 --probe-name http-probe --frontend-ip-name lb-frontend

# attach NIC ipconfig to backend pool
BACKEND_POOL_ID=$(az network lb address-pool show -g "${RG}" --lb-name microservice-lb -n microservice-lb-pool --query id -o tsv || true)

# If pool does not exist, fetch id of default pool:
if [ -z "$BACKEND_POOL_ID" ]; then
  BACKEND_POOL_ID=$(az network lb address-pool list -g "${RG}" --lb-name microservice-lb --query "[0].id" -o tsv)
fi

for nic in nic-ms-1 nic-ms-2; do
  IPCONFIG_ID=$(az network nic ip-config show -g "${RG}" --nic-name $nic -n ipconfig1 --query id -o tsv)
  az network nic ip-config update --ids $IPCONFIG_ID --lb-address-pools $BACKEND_POOL_ID || true
done
