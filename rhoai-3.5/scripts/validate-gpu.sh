#!/usr/bin/env bash
set -euo pipefail
oc get nodefeaturediscovery -A
oc get clusterpolicy
oc get pods -n nvidia-gpu-operator
oc get nodes -l nvidia.com/gpu.present=true -o custom-columns='NODE:.metadata.name,GPU:.status.allocatable.nvidia\.com/gpu'
