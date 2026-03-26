#!/usr/bin/env bash

set -euo pipefail

NAMESPACE="${NAMESPACE:-observability}"
RELEASE_PREFIX="${RELEASE_PREFIX:-ltgm}"
ENABLE_PROXY="${ENABLE_PROXY:-false}"
PROXY_TYPE="${PROXY_TYPE:-nginx}"

echo "Checking core workloads in namespace ${NAMESPACE}..."
kubectl get pods -n "${NAMESPACE}"

wait_for_release_pods() {
  local release_name="$1"
  echo "Waiting for pods in Helm release ${release_name}..."
  kubectl wait --for=condition=ready pod -l "app.kubernetes.io/instance=${release_name}" -n "${NAMESPACE}" --timeout=300s
}

releases=(
  "${RELEASE_PREFIX}-minio"
  "${RELEASE_PREFIX}-loki"
  "${RELEASE_PREFIX}-tempo"
  "${RELEASE_PREFIX}-mimir"
  "${RELEASE_PREFIX}-grafana"
  "${RELEASE_PREFIX}-alloy"
  "${RELEASE_PREFIX}-kube-state-metrics"
)

for release_name in "${releases[@]}"; do
  wait_for_release_pods "${release_name}"
done

echo "Verifying service endpoints..."
kubectl get svc "${RELEASE_PREFIX}-grafana" -n "${NAMESPACE}"
kubectl get svc "${RELEASE_PREFIX}-loki-loki-distributed-gateway" -n "${NAMESPACE}"
kubectl get svc "${RELEASE_PREFIX}-tempo-tempo-distributed-gateway" -n "${NAMESPACE}"
kubectl get svc "${RELEASE_PREFIX}-mimir-nginx" -n "${NAMESPACE}"
kubectl get svc "${RELEASE_PREFIX}-minio-console" -n "${NAMESPACE}"

if [[ "${ENABLE_PROXY}" == "true" ]]; then
  kubectl get svc "lgtm-${PROXY_TYPE}-proxy" -n "${NAMESPACE}"
fi

echo "Smoke tests passed."
