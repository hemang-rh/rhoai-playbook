# Hardware profiles

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. In the dashboard administrative settings, create a hardware profile for a full NVIDIA GPU and select `nvidia.com/gpu`.
2. Set default, minimum, and maximum CPU, memory, and GPU quantities. Match the scheduling settings to the worker pool. An illustrative profile uses one GPU, 8 CPUs, and 32 GiB of host RAM.
3. Create multi-GPU profiles when tensor parallelism requires them. Verify that the selected node has enough allocatable GPUs and that its taints allow the workload to schedule.
4. List profiles with `oc get hardwareprofile -A` and export the selected profile with `oc get hardwareprofile NAME -n NAMESPACE -o yaml`.
5. Remove status and server-generated metadata before committing the profile to GitOps. Use CRD fields from the installed version.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
