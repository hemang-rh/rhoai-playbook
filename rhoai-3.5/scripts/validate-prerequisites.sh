#!/usr/bin/env bash
set -euo pipefail
oc whoami
oc version
oc get clusterversion
oc get co
oc get nodes -o wide
oc get storageclass
oc get subscriptions -A
oc get csv -A
printf '\nReview support matrix, default dynamic storage and cluster health manually.\n'
