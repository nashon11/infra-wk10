#!/usr/bin/env bash
set -euo pipefail

az network vnet create \
  --name core-vnet --resource-group "${RG}" \
  --address-prefixes 10.1.0.0/16 --location "${LOCATION}"

az network vnet subnet create --vnet-name core-vnet --resource-group "${RG}" \
  --name public-subnet --address-prefixes 10.1.1.0/24

az network vnet subnet create --vnet-name core-vnet --resource-group "${RG}" \
  --name vm-subnet --address-prefixes 10.1.2.0/24

az network vnet subnet create --vnet-name core-vnet --resource-group "${RG}" \
  --name storage-subnet --address-prefixes 10.1.3.0/24

az network vnet subnet create --vnet-name core-vnet --resource-group "${RG}" \
  --name gateway-subnet --address-prefixes 10.1.4.0/27
