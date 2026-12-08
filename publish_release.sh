#!/usr/bin/env bash
set -euo pipefail

TAG="${1:-v2026.12}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v gh >/dev/null 2>&1; then
    echo "Error: GitHub CLI (gh) is required. Install via: brew install gh" >&2
    exit 1
fi

cd "${SCRIPT_DIR}"
(cd "${SCRIPT_DIR}/assets" && shasum -a 256 -c ../SHA256SUMS.txt)

if gh release view "${TAG}" >/dev/null 2>&1; then
    gh release upload "${TAG}" assets/* SHA256SUMS.txt --clobber
else
    gh release create "${TAG}" assets/* SHA256SUMS.txt \
        --title "OpenUR Dependencies Mirror (${TAG})" \
        --notes "SHA-256 verified vanilla upstream dependency archives for OpenUR."
fi
