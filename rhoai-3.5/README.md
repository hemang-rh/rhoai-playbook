# RHOAI 3.5 implementation playbook

Documentation reviewed December 10, 2026. Target OCP 4.21 support remains an explicit gate: installation requirements list 4.19–4.20 even though procedures reference 4.21. Confirm exact patch compatibility with Red Hat. No cluster tests performed.

## Run order
1. [Prerequisites](01-prerequisites.md)
2. [Operator Installation](02-operator-installation.md)
3. [Nvidia Gpu Configuration](03-nvidia-gpu-configuration.md)
4. [Rhoai Installation](04-rhoai-installation.md)
5. [Hardware Profiles](05-hardware-profiles.md)
6. [Model Storage](06-model-storage.md)
7. [Vllm Model Serving](07-vllm-model-serving.md)
8. [Networking And Security](08-networking-and-security.md)
9. [Llm D Configuration](09-llm-d-configuration.md)
10. [Benchmarking](10-benchmarking.md)
11. [Troubleshooting](11-troubleshooting.md)

[References](references.md) | [Architecture](architecture/inference.md)

Manifests are examples, not a turnkey installer. Run server-side dry runs after CRDs are installed. Scripts are read-only except the inference test, which sends a request.
