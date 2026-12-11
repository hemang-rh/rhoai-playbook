# Model storage

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. Choose the model source. For the baseline, use S3-compatible storage. Before using OCI or Hugging Face, check the dashboard and source guide for the selected deployment path.
2. If the model is gated, obtain authorization and keep tokens out of version control. For disconnected deployments, mirror model weights and runtime images internally.
3. For S3-compatible storage, upload the complete model weights, configuration, and tokenizer files under a versioned prefix. Create a connection in the AI project using read-only credentials.
4. Verify endpoint DNS, TLS, and the access policy.
5. Plan cache capacity and cold-start tests.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/
