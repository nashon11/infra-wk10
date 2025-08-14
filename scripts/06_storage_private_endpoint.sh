#!/usr/bin/env bash
set -euo pipefail

STORAGE_NAME="mystorage$RANDOM" # consider setting a stable name
az storage account create -g "${RG}" -n "${STORAGE_NAME}" -l "${LOCATION}" --sku Standard_LRS --kind StorageV2

# restrict public access
az storage account update -g "${RG}" -n "${STORAGE_NAME}" --default-action Deny --bypass AzureServices

STORAGE_ID=$(az storage account show -n "${STORAGE_NAME}" -g "${RG}" --query id -o tsv)

az network private-endpoint create -g "${RG}" --name storage-pe --vnet-name core-vnet --subnet storage-subnet \
  --private-connection-resource-id "${STORAGE_ID}" --group-id blob --connection-name storage-pe-conn

# Create Private DNS link (optional)
az network private-dns zone create -g "${RG}" -n "privatelink.blob.core.windows.net" || true
az network private-dns link vnet create -g "${RG}" -n dnslink-corevnet --zone-name "privatelink.blob.core.windows.net" --virtual-network core-vnet --registration-enabled false
