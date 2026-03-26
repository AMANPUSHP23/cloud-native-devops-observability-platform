#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

PROXY_TYPE="${1:-${PROXY_TYPE:-nginx}}"
NAMESPACE="${NAMESPACE:-default}"
RELEASE_PREFIX="${RELEASE_PREFIX:-ltgm}"

case "${PROXY_TYPE}" in
  nginx|apache)
    ;;
  *)
    echo "Unsupported proxy type: ${PROXY_TYPE}. Use 'nginx' or 'apache'." >&2
    exit 1
    ;;
esac

template_path="${PROJECT_ROOT}/deploy/proxy/${PROXY_TYPE}/k8s.yaml"

if [[ ! -f "${template_path}" ]]; then
  echo "Proxy manifest template not found: ${template_path}" >&2
  exit 1
fi

tmp_manifest="$(mktemp)"
trap 'rm -f "${tmp_manifest}"' EXIT

sed \
  -e "s/__NAMESPACE__/${NAMESPACE}/g" \
  -e "s/__RELEASE_PREFIX__/${RELEASE_PREFIX}/g" \
  "${template_path}" > "${tmp_manifest}"

kubectl apply -f "${tmp_manifest}"
kubectl rollout status deployment/"lgtm-${PROXY_TYPE}-proxy" -n "${NAMESPACE}" --timeout=180s
kubectl get svc "lgtm-${PROXY_TYPE}-proxy" -n "${NAMESPACE}"
