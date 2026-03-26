#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

required_files=(
  "README.md"
  "Dockerfile.helm"
  "azure-pipelines.yml"
  "scripts/install.sh"
  "scripts/install.ps1"
  "scripts/deploy-proxy.sh"
  "values/loki-distributed-values.yaml"
  "values/tempo-distributed-values.yaml"
  "values/mimir-distributed-values.yaml"
  "values/grafana-values.yaml"
)

echo "Validating repository structure..."
for file in "${required_files[@]}"; do
  if [[ ! -f "${ROOT_DIR}/${file}" ]]; then
    echo "Missing required file: ${file}" >&2
    exit 1
  fi
done

echo "Checking YAML syntax with Python..."
ROOT_DIR="${ROOT_DIR}" python3 - <<'PY'
import os
from pathlib import Path
import sys

try:
    import yaml
except ImportError:
    print("PyYAML is required on the build agent for validation.", file=sys.stderr)
    raise

root = Path(os.environ["ROOT_DIR"])
targets = (
    [root / "azure-pipelines.yml"]
    + list(root.glob("values/*.yaml"))
    + list(root.glob(".azuredevops/**/*.yml"))
    + list(root.glob(".azuredevops/**/*.yaml"))
    + list(root.glob("deploy/proxy/**/*.yaml"))
)
for target in targets:
    with target.open("r", encoding="utf-8") as fh:
        yaml.safe_load(fh)
print(f"Validated {len(targets)} YAML files.")
PY

echo "Validation complete."
