# Networking and security

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

For initial KServe use supported external route and token authentication options. Confirm DNS, TLS chain, OAuth proxy readiness, namespace RBAC, storage and registry egress. Keep inference private unless external access is required. Validate unauthorized requests fail and authorized requests succeed. NetworkPolicy must allow platform-required traffic; do not apply a generic deny-all without reviewing ingress/controller dependencies. For custom CA follow the RHOAI DSCI configuration guidance. For llm-d use Gateway API and Connectivity Link policies as documented; do not reuse an arbitrary default ingress certificate without verifying hostname and secret namespace.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploy_models_using_distributed_inference_with_llm-d/enabling-authentication-and-authorization-for-llm-inference-service_distributed-inference
