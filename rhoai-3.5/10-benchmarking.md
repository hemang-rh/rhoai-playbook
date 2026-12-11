# Benchmarking

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

1. Establish a baseline before changing architecture. Record the model revision, precision, GPU type and count, driver, runtime version, context limits, request distribution, and concurrency.
2. Warm up the deployment. Then run fixed-duration and fixed-concurrency tests using GuideLLM or an equivalent tool.
3. Track TTFT at p50, p95, and p99, along with inter-token latency, end-to-end latency, input and output tokens per second, errors, GPU utilization, and KV cache pressure.
4. Repeat with llm-d using the same model and workload. Test prefix reuse, mixed prompt lengths, and overload.
5. Compare SLO-compliant goodput and cost per million tokens alongside peak throughput. Record raw results and tool versions.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/
- https://github.com/vllm-project/guidellm
