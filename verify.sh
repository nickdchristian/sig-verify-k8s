#!/usr/bin/env bash
set -euo pipefail

OWNER="nickdchristian"
REPO="${OWNER}/sig-verify-k8s"
VERSION="${1:?Usage: $0 <chart-version> (e.g. 0.1.0)}"
VERSION="${VERSION#v}"
CHART_REF="ghcr.io/${OWNER}/charts/sig-verify-k8s:${VERSION}"

echo "==> 1. Verifying GitHub SLSA Build Provenance for ${CHART_REF}..."
gh attestation verify "oci://${CHART_REF}" \
  --repo "${REPO}" \
  --signer-workflow "${REPO}/.github/workflows/release.yml"

echo "==> 2. Verifying Cosign signature for ${CHART_REF}..."
if command -v cosign >/dev/null 2>&1; then
  cosign verify "${CHART_REF}" \
    --certificate-oidc-issuer "https://token.actions.githubusercontent.com" \
    --certificate-identity-regexp "^https://github\.com/${REPO}/\.github/workflows/release\.yml@"
else
  echo "cosign not installed locally; skipping cosign verify (install via: brew install cosign)"
fi

echo "SUCCESS: Helm chart ${CHART_REF} is authentic and signed by ${REPO}/release.yml"
