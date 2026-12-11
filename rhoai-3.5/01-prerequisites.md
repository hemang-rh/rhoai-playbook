# Prerequisites

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

## Support gate

The installation guide lists OCP 4.19–4.20. The procedure says 4.19 or later and discusses OLMv1 on 4.21, so production support for 4.21 still requires confirmation.

Confirm the exact OCP, RHOAI, and GPU Operator versions and entitlement with Red Hat before proceeding.

## Inventory
- Cluster administrator with configured identity provider; verify cluster Operators healthy.
- Dynamic default StorageClass; capacity for platform and model cache.
- GPU workers with sufficient VRAM, host RAM, CPU and disk; supported GPU/driver/runtime combination.
- Registry and object storage reachability, DNS, trusted CA and pull credentials. For disconnected environments use mirrored catalogs/images and internal model artifacts.
- Check for conflicting Open Data Hub or independently installed KServe components.
- Record infrastructure type, GPU model/count, NICs, storage, and intended model/context.

## Validation

1. From `rhoai-3.5/`, run `bash scripts/validate-prerequisites.sh`.
2. Resolve any failures before proceeding to Operator installation.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/
