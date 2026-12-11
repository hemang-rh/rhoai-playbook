# Model storage

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

For the baseline use S3-compatible storage with read-only credentials and a connection in the AI project. Upload complete model weights, config and tokenizer files under a versioned prefix. Confirm endpoint DNS, TLS and access policy. Other documented source types depend on the selected deployment path; inspect the dashboard and source guide before using OCI or Hugging Face. For gated models obtain authorization, and never commit tokens. Plan cache capacity and cold-start tests. For disconnected deployments mirror weights and runtime images internally.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/
