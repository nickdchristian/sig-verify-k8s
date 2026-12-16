# sig-verify-k8s

Signed Kubernetes Helm chart (OCI in GHCR) + Kyverno admission policy demo.

## Defense Model
- **Environment Gate (`release`)**: Blocks Helm OCI push and signing without human approval.
- **OCI Chart Signing + SLSA Provenance**: Signs the Helm chart digest in GHCR with Cosign and attaches GitHub build provenance.
- **Cluster Admission Policy (`policies/verify-image.yaml`)**: Kyverno `ClusterPolicy` that blocks any Pod using `ghcr.io/nickdchristian/sig-verify-container` unless it is signed by the exact `release.yml` workflow in `nickdchristian/sig-verify-container`.
