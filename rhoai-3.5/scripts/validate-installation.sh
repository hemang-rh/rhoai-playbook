#!/usr/bin/env bash
set -euo pipefail
oc get dscinitialization
oc get datasciencecluster
oc get pods -n "${RHOAI_NAMESPACE:-redhat-ods-applications}"
oc get inferenceservice -A
