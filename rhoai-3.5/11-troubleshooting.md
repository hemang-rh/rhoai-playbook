# Troubleshooting

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

| Symptom | Inspect |
|---|---|
| Operator pending | CSV, subscription, install plan, catalog health |
| DSC not Ready | DSC/DSCI conditions, Operator logs, dependencies |
| GPU absent | NFD labels, ClusterPolicy, device plugin, driver logs |
| Pod Pending | events, GPU availability, quota, node selectors, taints |
| CUDA OOM | model weights, KV cache, context, concurrency, TP |
| Image pull error | image reference, pull secret, proxy/mirror |
| Model load failure | source permissions, artifacts, CA, disk |
| 401/403 | token expiry, auth policy, RBAC |
| 503 | readiness, endpoints, gateway conditions, backend health |
| llm-d routing failure | Gateway/HTTPRoute status, inference pool/EPP, worker readiness |

1. Find the symptom in the table and inspect the corresponding resources.
2. For model pod issues, check namespace events, pod details, and recent container logs. Avoid including secrets in diagnostic output.

   ```sh
   oc get events -n MODEL_NAMESPACE --sort-by=.lastTimestamp
   oc describe pod POD -n MODEL_NAMESPACE
   oc logs POD -n MODEL_NAMESPACE --all-containers --tail=200
   ```

3. Record the relevant version information and redact diagnostic evidence before escalating.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploy_models_using_distributed_inference_with_llm-d/deploying-models-using-distributed-inference_distributed-inference
