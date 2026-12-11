# OpenShift AI installation

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. Install the OpenShift AI 3.5 Operator from its catalog and verify the installed CSV version.
2. For a new cluster, use the Operator-generated `DataScienceCluster` (DSC) defaults as the starting point. Inspect the installed schema and validate the minimal new-cluster example with a server-side dry run.

   ```sh
   oc explain datasciencecluster.spec.components.kserve
   oc apply --dry-run=server -f manifests/datasciencecluster/example.yaml
   ```

3. Enable `dashboard` and `kserve`. Disable unused components only after checking the installed schema and existing dependencies. On a new cluster, merge applicable example settings into the generated DSC. On an existing cluster, back up the live DSC and use a targeted patch that leaves status fields intact.
4. Review `DSCInitialization` (DSCI) status and CA settings. Check that the DSC is Ready and the application pods are healthy, then run the installation validation script.

   ```sh
   oc get dscinitialization
   oc get datasciencecluster
   bash scripts/validate-installation.sh
   ```

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/installing_and_uninstalling_openshift_ai_self-managed/installing-and-deploying-openshift-ai_install
