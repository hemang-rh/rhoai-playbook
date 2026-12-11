# llm-d configuration

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

Can be added after baseline. Install Connectivity Link and Leader Worker Set (cert-manager already installed). Enable the advanced KServe integration according to the installed DSC schema and official guide. Configure Gateway API first, then Connectivity Link authentication in the documented order. Verify GatewayClass and `openshift-ai-inference` Gateway in `openshift-ingress` for the documented default path. Confirm Programmed/Accepted conditions and authorization before deploying an LLMInferenceService.

Start with aggregated workers; then evaluate prefix-aware routing, multi-node or prefill/decode disaggregation. Plan GPU topology, RDMA/RoCE and NIC capacity before disaggregation. Do not install the separate Red Hat AI Inference Helm stack on top of RHOAI-managed KServe without an explicitly supported integration procedure. Feature maturity varies: topology selector, gateway discovery and request-volume autoscaling are Technology Preview per release notes; verify each feature independently.

```sh
oc get gatewayclass
oc get gateway -A
oc api-resources | grep -Ei 'llminference|leaderworker|inferencepool|kuadrant'
oc get llminferenceservice -A
```

Use the version-specific official LLMInferenceService example and export the reconciled deployment. No speculative llm-d CR manifest is supplied.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploy_models_using_distributed_inference_with_llm-d/deploying-models-using-distributed-inference_distributed-inference
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/technology-preview-features_relnotes
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploy_models_using_distributed_inference_with_llm-d/enabling-authentication-and-authorization-for-llm-inference-service_distributed-inference
