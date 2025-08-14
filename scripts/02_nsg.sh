#!/usr/bin/env bash
set -euo pipefail

az network nsg create -g "${RG}" -n nsg-public
az network nsg create -g "${RG}" -n nsg-vm
az network nsg create -g "${RG}" -n nsg-storage

# basic example rules (customize your IP and needs)
az network nsg rule create -g "${RG}" --nsg-name nsg-public -n AllowHTTP --priority 100 --access Allow --protocol Tcp --direction Inbound --destination-port-ranges 80
az network nsg rule create -g "${RG}" --nsg-name nsg-vm -n AllowInternalHTTP --priority 100 --access Allow --protocol Tcp --direction Inbound --source-address-prefixes 10.1.0.0/16 --destination-port-ranges 80 443

az network vnet subnet update -g "${RG}" --vnet-name core-vnet --name public-subnet --network-security-group nsg-public
az network vnet subnet update -g "${RG}" --vnet-name core-vnet --name vm-subnet --network-security-group nsg-vm
az network vnet subnet update -g "${RG}" --vnet-name core-vnet --name storage-subnet --network-security-group nsg-storage
