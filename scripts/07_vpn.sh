#!/usr/bin/env bash
set -euo pipefail

# public ip for vpn gateway
az network public-ip create -g "${RG}" -n vpn-gw-pip --allocation-method Static --sku Standard

# create vpn gateway (can take 20-30 minutes)
az network vnet-gateway create -g "${RG}" -n vpn-gw --public-ip-address vpn-gw-pip --vnet core-vnet --gateway-type Vpn --vpn-type RouteBased --sku VpnGw1 --no-wait

# create a placeholder local gateway (replace <ONPREM_PUBLIC_IP> and address prefixes later)
echo "To complete VPN you must create a local gateway with ONPREM_PUBLIC_IP and then create connection with shared key."
