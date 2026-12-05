#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${ROOT_DIR}/dist"
OUT_ZIP="${OUT_DIR}/stopping-agent.zip"

mkdir -p "${OUT_DIR}"
rm -f "${OUT_ZIP}"

(
  cd "${ROOT_DIR}/skills"
  zip -r -q "${OUT_ZIP}" stopping-agent -x "*/.DS_Store"
)

echo "Built ${OUT_ZIP}"
echo "Upload via Claude.ai -> Settings -> Capabilities -> Skills"
