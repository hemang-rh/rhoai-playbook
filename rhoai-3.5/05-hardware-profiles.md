# Hardware profiles

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

In the dashboard administrative settings create a hardware profile for a full NVIDIA GPU. Select `nvidia.com/gpu`; define default/min/max CPU, memory and GPU quantities and scheduling settings matching the worker pool. Example: one GPU, 8 CPU and 32 GiB host RAM (illustrative only). Create multi-GPU profiles when tensor parallelism requires them. Validate selected node has enough allocatable GPUs and no conflicting taints. Export the actual profile with `oc get hardwareprofile -A` and `oc get hardwareprofile NAME -n NAMESPACE -o yaml`; strip status and server metadata before GitOps. Do not guess version-specific profile CRD fields.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
