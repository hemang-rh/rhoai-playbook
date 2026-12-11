# Inference architectures

## Baseline
```mermaid
flowchart TD
 C[Client] --> R[Authenticated KServe endpoint]
 R --> V[vLLM pod]
 V --> G[NVIDIA GPU]
 S[Model storage] --> V
```
## llm-d (illustrative disaggregated topology)
```mermaid
flowchart TD
 C[Client] --> G[Gateway API and Connectivity Link]
 G --> E[Endpoint picker and scheduler]
 E --> P[Prefill workers]
 E --> D[Decode workers]
 P -->|KV transfer| D
```
Aggregated workers are also supported patterns; verify feature maturity and networking requirements.
