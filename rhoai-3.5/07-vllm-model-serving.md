# vLLM model serving

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. Create an AI project. If you use the optional namespace and quota manifest, adjust it before deployment.
2. Select model deployment in the dashboard. Choose a supported NVIDIA vLLM runtime, the model source, and a hardware profile. Configure the route and token authentication.
3. Start with one replica and a model that fits the selected GPU. For a two-GPU deployment, example settings are `--tensor-parallel-size 2`, `--max-model-len 8192`, and `--gpu-memory-utilization 0.90`. Tune these for the actual model and runtime.
4. Check pod readiness and endpoint status. Test inference with a trusted TLS chain and the actual model ID.

   ```sh
   oc get inferenceservice,servingruntime -n MODEL_NAMESPACE
   oc get pods -n MODEL_NAMESPACE
   MODEL_URL=https://example.invalid MODEL_ID=my-model TOKEN=... bash scripts/test-inference.sh
   ```

5. Export the dashboard-generated `InferenceService` and `ServingRuntime` for reproducibility. Use those resources as the source of truth for runtime image references and model format names.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/configuring_your_model-serving_platform/customizing-model-deployments_rhoai-admin
