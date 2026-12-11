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

1. On OCP 4.21, follow the OCP guide’s instructions for disabling the OLMv1 catalog to restore standard installation for dependency Operators.
2. In the OpenShift console, go to **Ecosystem > OperatorHub**. For each dependency Operator, select the vendor-supported catalog, channel, and namespace. Use manual approval if your change-control process requires it.
3. Install the dependency Operators. If you use managed KServe, skip standalone upstream KServe.
4. Verify the installed Operators and their subscriptions with `oc get csv -A` and `oc get subscriptions -A`.
5. Record the actual channels and installed versions before writing the GitOps subscriptions.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
