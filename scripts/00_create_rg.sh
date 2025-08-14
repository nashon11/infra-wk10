#!/usr/bin/env bash
set -euo pipefail
az group create --name "${RG}" --location "${LOCATION}"
