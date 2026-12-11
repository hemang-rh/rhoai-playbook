# NVIDIA GPU configuration

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. Install Node Feature Discovery (NFD) and create its `NodeFeatureDiscovery` instance using the Operator defaults.
2. Install the NVIDIA GPU Operator and create a `ClusterPolicy` from its supported default example. If drivers are preinstalled or you use GPU passthrough, follow NVIDIA’s instructions for your platform to avoid conflicting drivers.
3. Wait for reconciliation and for the driver, toolkit, and device plugin to be ready. Check their status and run GPU validation.

   ```sh
   oc get nodefeaturediscovery -A
   oc get clusterpolicy
   oc get pods -n nvidia-gpu-operator
   bash scripts/validate-gpu.sh
   ```

4. Start with full GPUs. For MIG, use supported hardware and explicitly advertised MIG resources. Time slicing does not provide VRAM isolation.
5. Confirm node taints, workload tolerations, and the allocatable GPU count. Run a supported CUDA diagnostic workload before deploying a model.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.nvidia.com/datacenter/cloud-native/gpu-operator/latest/openshift/overview.html
