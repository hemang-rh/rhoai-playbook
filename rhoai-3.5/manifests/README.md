# Example manifests

1. Use the generated `DataScienceCluster` as the starting point for DSC settings. Adjust the illustrative project quota for your deployment.
2. After the relevant CRDs are installed, validate each example with `oc apply --dry-run=server -f FILE`.
3. Export the actual Operator subscriptions, hardware profiles, runtimes, `InferenceService` objects, and llm-d resources from the installed version for GitOps.
