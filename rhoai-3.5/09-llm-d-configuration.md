# llm-d configuration

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. After the baseline is in place, confirm cert-manager is installed, then install Red Hat Connectivity Link and Leader Worker Set. Use the separate Red Hat AI Inference Helm stack with RHOAI-managed KServe only if an explicitly supported integration procedure covers that setup.
2. Enable the advanced KServe integration using the installed DSC schema and the official guide. Configure Gateway API first, then configure Connectivity Link authentication in the documented order.
3. For the documented default setup, verify the `GatewayClass` and the `openshift-ai-inference` Gateway in `openshift-ingress`. Confirm the `Programmed` and `Accepted` conditions and authorization before deploying an `LLMInferenceService`.

   ```sh
   oc get gatewayclass
   oc get gateway -A
   oc api-resources | grep -Ei 'llminference|leaderworker|inferencepool|kuadrant'
   ```

4. Deploy aggregated workers using the official `LLMInferenceService` example for your version. Check reconciliation and export the reconciled deployment.

   ```sh
   oc get llminferenceservice -A
   ```

5. Evaluate prefix-aware routing, multi-node deployment, or prefill/decode disaggregation after validating aggregated workers. Plan GPU topology, RDMA/RoCE, and NIC capacity before disaggregating. Verify feature maturity independently. The release notes list topology selector, gateway discovery, and request-volume autoscaling as Technology Preview.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploy_models_using_distributed_inference_with_llm-d/deploying-models-using-distributed-inference_distributed-inference
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/release_notes/technology-preview-features_relnotes
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploy_models_using_distributed_inference_with_llm-d/enabling-authentication-and-authorization-for-llm-inference-service_distributed-inference
