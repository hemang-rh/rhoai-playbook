# Operator installation

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

| Operator | When |
|---|---|
| Node Feature Discovery | NVIDIA baseline |
| NVIDIA GPU Operator | NVIDIA baseline |
| cert-manager Operator for Red Hat OpenShift | KServe baseline |
| Red Hat OpenShift AI | baseline |
| Red Hat Connectivity Link | llm-d |
| Red Hat Leader Worker Set | llm-d |
| Cluster Observability Operator | optional llm-d dashboards |
| Red Hat build of Kueue | optional workload admission, not request routing |
| Service Mesh 3.x and OGX | conditional RAG/OGX or selected mesh architecture |
| JobSet | trainer only |

Install using Ecosystem > OperatorHub. Select vendor-supported catalog, channel and namespace for each; use manual approval if change control requires it. On OCP 4.21 the guide describes disabling the OLMv1 catalog to restore standard installation for dependency Operators; follow the OCP instructions rather than guessing a patch. Verify `oc get csv -A` and `oc get subscriptions -A`. Do not deploy standalone upstream KServe alongside managed KServe. Capture actual channels and versions for GitOps before authoring subscriptions.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
