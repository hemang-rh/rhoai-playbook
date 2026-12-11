# vLLM model serving

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

Create an AI project, select model deployment, choose a supported NVIDIA vLLM runtime and model source, select a hardware profile, and configure route and token authentication. Start with one replica and a model fitting the GPU. For a two-GPU model example: `--tensor-parallel-size 2`, `--max-model-len 8192`, `--gpu-memory-utilization 0.90`; tune against actual model and runtime. Use the dashboard-generated InferenceService and ServingRuntime as the source of truth. Verify pod readiness and endpoint status. Export generated resources for reproducibility; do not hardcode unverified runtime images or model format names.

```sh
oc get inferenceservice,servingruntime -n MODEL_NAMESPACE
oc get pods -n MODEL_NAMESPACE
MODEL_URL=https://example.invalid MODEL_ID=my-model TOKEN=... bash scripts/test-inference.sh
```

Use a trusted TLS chain and real model ID. The example namespace/quota manifest is optional and should be adjusted before deployment.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/configuring_your_model-serving_platform/customizing-model-deployments_rhoai-admin
