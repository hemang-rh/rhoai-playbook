# Networking and security

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. Keep KServe inference private unless external access is required. If you need an external route, use the supported route and token authentication options.
2. Confirm DNS, the TLS chain, OAuth proxy readiness, namespace RBAC, and egress to storage and registries. For a custom CA, follow the RHOAI DSCI configuration guidance.
3. Review ingress and controller dependencies before applying a deny-all `NetworkPolicy`. Allow the traffic the platform requires.
4. For llm-d, follow the documented Gateway API and Connectivity Link policies. If reusing a default ingress certificate, verify the hostname and the secret’s namespace first.
5. Verify that unauthorized requests fail and authorized requests succeed.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploying_models/deploying_models
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/deploy_models_using_distributed_inference_with_llm-d/enabling-authentication-and-authorization-for-llm-inference-service_distributed-inference
