# NVIDIA GPU configuration

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

Install NFD and create its NodeFeatureDiscovery instance using Operator defaults. Install NVIDIA GPU Operator and create ClusterPolicy from its supported default example. Wait for reconciliation, driver, toolkit and device plugin readiness. If drivers are preinstalled or GPU passthrough is used, follow the appropriate NVIDIA platform instructions; do not install conflicting drivers.

```sh
oc get nodefeaturediscovery -A
oc get clusterpolicy
oc get pods -n nvidia-gpu-operator
bash scripts/validate-gpu.sh
```

Use full GPUs first. For MIG use supported hardware and explicitly advertised MIG resources; time slicing does not isolate VRAM. Confirm node taints/tolerations and allocatable GPU count. Run a supported CUDA diagnostic workload before model deployment.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.nvidia.com/datacenter/cloud-native/gpu-operator/latest/openshift/overview.html
