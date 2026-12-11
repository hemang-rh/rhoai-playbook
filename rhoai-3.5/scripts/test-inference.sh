#!/usr/bin/env bash
set -euo pipefail
: "${MODEL_URL:?Set API base URL}"
: "${MODEL_ID:?Set served model ID}"
: "${TOKEN:?Set bearer token}"
command -v jq >/dev/null
jq -n --arg model "$MODEL_ID" '{model:$model,messages:[{role:"user",content:"Explain OpenShift AI in one sentence."}],max_tokens:100}' | curl --fail-with-body --silent --show-error --max-time 120 "${MODEL_URL%/}/v1/chat/completions" -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' --data-binary @-
