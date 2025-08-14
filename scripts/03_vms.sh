#!/usr/bin/env bash
set -euo pipefail

# Create two NICs and two VMs (no public IPs)
for i in 1 2; do
  az network nic create -g "${RG}" -n nic-ms-${i} --vnet-name core-vnet --subnet vm-subnet
done

for i in 1 2; do
  az vm create -g "${RG}" -n vm-ms-${i} --nics nic-ms-${i} --image UbuntuLTS \
    --admin-username azureuser --generate-ssh-keys --no-wait
done

# Wait for VMs to be ready then install nginx via run-command
for vm in vm-ms-1 vm-ms-2; do
  az vm run-command invoke -g "${RG}" -n $vm --command-id RunShellScript --scripts "sudo apt-get update && sudo apt-get install -y nginx && echo '<html><body><h1>'\$(hostname)'</h1></body></html>' | sudo tee /var/www/html/index.html && sudo systemctl restart nginx"
done
