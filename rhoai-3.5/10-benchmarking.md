# Benchmarking

**Scope:** RHOAI 3.5, NVIDIA GPUs. Target OCP 4.21 is not yet support-verified. Examples are not cluster-tested.

Establish an apples-to-apples baseline before changing architecture. Record model revision, precision, GPU type/count, driver, runtime version, context limits, request distribution and concurrency. Warm up, then run fixed-duration and fixed-concurrency tests using GuideLLM or equivalent. Track TTFT p50/p95/p99, inter-token latency, end-to-end latency, input/output tokens per second, errors, GPU utilization and KV cache pressure. Compare SLO-compliant goodput and cost per million tokens, not peak throughput alone. Repeat with llm-d under identical model and workload; test prefix reuse, mixed prompt lengths and overload. Record raw results and tool versions. No measured results are asserted.

## References
- https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/
- https://github.com/vllm-project/guidellm
