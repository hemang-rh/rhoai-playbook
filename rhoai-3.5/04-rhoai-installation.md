# OpenShift AI installation

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

Install the 3.5 Operator via its catalog; verify installed CSV version. Create DataScienceCluster using the Operator-generated defaults. Enable dashboard and kserve; disable unused components only after confirming the installed schema and existing dependencies. Do not replace a live DSC wholesale.

```sh
oc get dscinitialization
oc get datasciencecluster
oc explain datasciencecluster.spec.components.kserve
oc apply --dry-run=server -f manifests/datasciencecluster/example.yaml
```

The manifest is a minimal new-cluster example; merge into the generated DSC as appropriate. Review DSCI status and CA settings; check DSC Ready and application pods. On existing clusters use a targeted patch after backup. Do not modify status fields. Run `bash scripts/validate-installation.sh`.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
