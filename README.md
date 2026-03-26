# Azure DevOps CI/CD Automation & Observability Platform

[![Kubernetes](https://img.shields.io/badge/Kubernetes-v1.24+-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![Grafana](https://img.shields.io/badge/Grafana-10.x-F46800?style=for-the-badge&logo=grafana&logoColor=white)](https://grafana.com/)
[![Docker](https://img.shields.io/badge/Docker-Compatible-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/)
[![Helm](https://img.shields.io/badge/Helm-v3.x-0F1689?style=for-the-badge&logo=helm&logoColor=white)](https://helm.sh/)
[![Azure DevOps](https://img.shields.io/badge/Azure_DevOps-Ready-0078D7?style=for-the-badge&logo=azuredevops&logoColor=white)](https://azure.microsoft.com/products/devops)
[![License](https://img.shields.io/badge/License-MIT-2EA44F?style=for-the-badge)](LICENSE)

> A Kubernetes-first delivery and observability platform that combines LGTM stack deployment, Azure DevOps CI/CD automation, self-hosted Linux agents, and optional reverse-proxy exposure.

## Overview

This repository packages a complete observability lab around:

- Loki for logs
- Grafana for dashboards and exploration
- Tempo for traces
- Mimir for metrics
- Alloy for telemetry collection
- Minio for S3-compatible storage
- kube-state-metrics and node-exporter for Kubernetes and node telemetry

It supports two operating modes:

| Mode | Purpose | Entry Point |
| --- | --- | --- |
| Local / lab deployment | Fast Kubernetes setup on Docker Desktop, Kind, or Minikube | `scripts/install.sh`, `scripts/install.ps1` |
| Azure DevOps delivery | Multi-stage CI/CD with self-hosted Linux agents and optional proxy rollout | `azure-pipelines.yml` |

## Platform View

```text
                                +--------------------+
                                |   Azure Boards     |
                                | Epics / Features   |
                                | Tasks / PR links   |
                                +---------+----------+
                                          |
                                          v
                                +--------------------+
                                | Azure Pipelines    |
                                | Validate -> Build  |
                                | Deploy -> Smoke    |
                                +---------+----------+
                                          |
                                          v
                             +----------------------------+
                             | Self-Hosted Linux Agent    |
                             | Docker / Helm / kubectl    |
                             +-------------+--------------+
                                           |
                                           v
+-----------------------------------------------------------------------------------+
| Kubernetes Cluster                                                                |
|                                                                                   |
|   +----------------------+                                                        |
|   | Alloy                | collects metrics, logs, traces                         |
|   +----------+-----------+                                                        |
|              |                                                                    |
|              v                                                                    |
|   +----------+----------+   +-------------------+   +--------------------------+  |
|   | Loki                 |   | Mimir            |   | Tempo                    |  |
|   | logs                 |   | metrics          |   | traces                   |  |
|   +----------+-----------+   +---------+--------+   +-------------+------------+  |
|              \__________________________|__________________________/               |
|                                         |                                          |
|                                         v                                          |
|                                 +---------------+                                  |
|                                 | Grafana       |                                  |
|                                 | dashboards    |                                  |
|                                 | Explore UI    |                                  |
|                                 +-------+-------+                                  |
|                                         |                                          |
|                                         v                                          |
|                           +-------------------------------+                        |
|                           | Optional Nginx / Apache Proxy |                        |
|                           | LoadBalancer exposure         |                        |
|                           +-------------------------------+                        |
|                                                                                   |
+-----------------------------------------------------------------------------------+
```

## What This Repository Includes

### Core deployment assets

- Cross-platform installation and cleanup scripts
- Helm values for each LGTM component
- Grafana dashboards and datasource provisioning
- Docker-based Helm fallback when Helm is not installed locally

### Azure DevOps delivery assets

- Multi-stage pipeline definitions
- Self-hosted Linux agent bootstrap script
- Azure VM Bicep template for agent provisioning
- Optional Nginx or Apache reverse-proxy deployment
- Smoke-test and validation scripts for CI/CD execution

## Repository Map

```text
.
|-- azure-pipelines.yml
|-- .azuredevops/
|   `-- pipelines/templates/
|-- deploy/
|   `-- proxy/
|       |-- nginx/
|       `-- apache/
|-- docs/
|   `-- azure-devops-workflow.md
|-- infra/
|   `-- azure/agent-vm.bicep
|-- scripts/
|   |-- install.sh
|   |-- install.ps1
|   |-- uninstall.sh
|   |-- uninstall.ps1
|   |-- update-grafana-dashboards.sh
|   |-- update-grafana-dashboards.ps1
|   |-- deploy-proxy.sh
|   |-- ci/
|   `-- azure/
`-- values/
```

## Quick Start

### Prerequisites

| Requirement | Version | Notes |
| --- | --- | --- |
| Kubernetes | 1.24+ | Tested on Docker Desktop, Kind, and Minikube |
| kubectl | Latest | Must already point to the target cluster |
| Helm | 3.x | Optional when Docker is available |
| Docker | Latest | Needed for containerized Helm mode |
| PowerShell | 7+ | Required for Windows and supported cross-platform |

### Local deployment

Linux, macOS, WSL:

```bash
./scripts/install.sh
```

PowerShell 7 on Windows, Linux, or macOS:

```powershell
./scripts/install.ps1
```

### Default runtime values

| Variable | Default | Description |
| --- | --- | --- |
| `NAMESPACE` | `default` | Kubernetes namespace for deployment |
| `RELEASE_PREFIX` | `ltgm` | Prefix applied to Helm release names |
| `HELM_TIMEOUT` | `10m` | Helm install/upgrade timeout |

Example:

```bash
export NAMESPACE=observability
export RELEASE_PREFIX=ltgm
export HELM_TIMEOUT=15m
./scripts/install.sh
```

## Access Points

| Service | Access | Default Credentials |
| --- | --- | --- |
| Grafana | `kubectl port-forward svc/ltgm-grafana 3000:80 -n <namespace>` | `admin / admin123` |
| Minio Console | `kubectl port-forward svc/ltgm-minio-console 9001:9001 -n <namespace>` | `admin / password123` |

## Deployment Flow

### Local script flow

```text
install.sh / install.ps1
        |
        +--> detect Helm or Docker-backed Helm
        +--> validate kubectl connectivity
        +--> create namespace
        +--> install Minio
        +--> install Loki / Tempo / Mimir / Grafana / Alloy
        +--> install kube-state-metrics and node-exporter
        `--> print access commands
```

### Azure DevOps flow

```text
Validate
  -> check repository structure
  -> parse YAML assets

Build
  -> build Docker image from Dockerfile.helm
  -> push Helm tooling image

Deploy
  -> run on self-hosted Linux agent
  -> install LGTM stack into target namespace
  -> optionally deploy Nginx or Apache proxy

Smoke Test
  -> verify key services and release pods
```

## Azure DevOps Enablement

The repository contains the missing project pieces needed to support the Azure DevOps resume claims.

### Included assets

- `azure-pipelines.yml`
- `.azuredevops/pipelines/templates/`
- `scripts/azure/install-self-hosted-agent.sh`
- `infra/azure/agent-vm.bicep`
- `scripts/deploy-proxy.sh`
- `deploy/proxy/nginx/k8s.yaml`
- `deploy/proxy/apache/k8s.yaml`
- `docs/azure-devops-workflow.md`

### Suggested rollout

1. Provision an Ubuntu VM with `infra/azure/agent-vm.bicep`.
2. Register the VM into Azure DevOps with `scripts/azure/install-self-hosted-agent.sh`.
3. Create Azure DevOps service connections for your registry and Kubernetes or AKS cluster.
4. Set pipeline variables such as `agentPoolName`, `namespace`, `releasePrefix`, `enableProxy`, and `proxyType`.
5. Run `azure-pipelines.yml`.

### Azure Boards structure

Use this hierarchy for planning and traceability:

- Epic: Azure DevOps CI/CD Automation & Observability Platform
- Feature: Kubernetes LGTM Stack Deployment
- Feature: Azure DevOps CI/CD Automation
- Feature: Self-Hosted Linux Agent Platform
- Feature: Secure Reverse Proxy Exposure
- Task: Validation pipeline
- Task: Helm image build and push
- Task: Kubernetes deployment automation
- Task: Smoke testing
- Task: Linux agent VM provisioning
- Task: Proxy deployment and verification

## Reverse Proxy Options

Both proxy options deploy two replicas and expose Grafana and Minio through a Kubernetes `LoadBalancer`.

| Proxy | Script | Template |
| --- | --- | --- |
| Nginx | `./scripts/deploy-proxy.sh nginx` | `deploy/proxy/nginx/k8s.yaml` |
| Apache | `./scripts/deploy-proxy.sh apache` | `deploy/proxy/apache/k8s.yaml` |

Example:

```bash
export NAMESPACE=observability
export RELEASE_PREFIX=ltgm
./scripts/deploy-proxy.sh nginx
```

## Configuration Files

| File | Purpose |
| --- | --- |
| `values/minio-values.yaml` | Minio object storage configuration |
| `values/loki-distributed-values.yaml` | Loki distributed log storage |
| `values/tempo-distributed-values.yaml` | Tempo tracing backend |
| `values/mimir-distributed-values.yaml` | Mimir metrics backend |
| `values/alloy-values.yaml` | Alloy collector configuration |
| `values/grafana-values.yaml` | Grafana deployment, dashboards, and datasources |
| `values/kube-state-metrics-values.yaml` | kube-state-metrics configuration |
| `values/node-exporter-values.yaml` | node-exporter Helm configuration |
| `values/node-exporter-docker-desktop-daemonset.yaml` | Docker Desktop compatible node-exporter |
| `values/kubernetes-dashboards-configmap.yaml` | Custom Grafana dashboards |

## Node Exporter Modes

| Environment | Deployment Method | Why |
| --- | --- | --- |
| Docker Desktop | Custom DaemonSet manifest | Avoids mount-propagation issues and disables problematic collectors |
| Standard Kubernetes | Helm chart | Uses normal node-exporter chart behavior |

Manual examples:

```bash
# Docker Desktop mode
kubectl apply -n <namespace> -f values/node-exporter-docker-desktop-daemonset.yaml

# Standard Kubernetes mode
helm install ltgm-node-exporter prometheus-community/prometheus-node-exporter \
  --namespace <namespace> \
  -f values/node-exporter-values.yaml
```

## Containerized Helm

If Helm is not available locally, the scripts can fall back to Docker-backed Helm execution.

### Bash

```bash
./scripts/helm-container.sh version
./scripts/helm-container.sh --test-connection
./scripts/helm-container.sh --pull-images
./scripts/helm-container.sh --kubectl get nodes
```

### PowerShell

```powershell
./scripts/helm-container.ps1 version
./scripts/helm-container.ps1 --test-connection
./scripts/helm-container.ps1 --pull-images
./scripts/helm-container.ps1 --kubectl get nodes
```

## Usage Examples

### Send logs to Loki

```yaml
clients:
  - url: http://ltgm-loki-loki-distributed-gateway.default.svc.cluster.local:80/loki/api/v1/push
```

### Send traces to Tempo

```yaml
exporters:
  otlp:
    endpoint: http://ltgm-tempo-distributor.default.svc.cluster.local:4317
    tls:
      insecure: true
```

### Explore in Grafana

- Metrics with PromQL against Mimir
- Logs with LogQL against Loki
- Traces with Tempo search
- Correlation across logs and traces through TraceID

## Troubleshooting

### Pod startup issues

```bash
kubectl get pods -n <namespace>
kubectl describe pod <pod-name> -n <namespace>
kubectl logs <pod-name> -n <namespace>
```

### Storage issues

```bash
kubectl get pvc -n <namespace>
kubectl get storageclass
```

### Service access issues

```bash
kubectl get svc -n <namespace>
kubectl port-forward svc/<service-name> <local-port>:<service-port> -n <namespace>
```

### Dashboard issues

```bash
./scripts/update-grafana-dashboards.sh
```

```powershell
./scripts/update-grafana-dashboards.ps1
```

### Containerized Helm issues

```bash
docker info
./scripts/helm-container.sh --test-connection
./scripts/helm-container.sh version
```

## Cleanup

Bash:

```bash
./scripts/uninstall.sh
```

PowerShell:

```powershell
./scripts/uninstall.ps1
```

## Production Notes

This repository is optimized for lab and workshop environments first. Before production use, review:

- default passwords
- TLS between components
- secrets management
- storage class and retention settings
- replica counts and HA behavior
- network policies and ingress

## Additional Documentation

- [Azure DevOps Workflow](docs/azure-devops-workflow.md)
- [Loki Documentation](https://grafana.com/docs/loki/)
- [Tempo Documentation](https://grafana.com/docs/tempo/)
- [Grafana Documentation](https://grafana.com/docs/grafana/)
- [Minio Documentation](https://min.io/docs/)
- [Helm Documentation](https://helm.sh/docs/)

## License

MIT. See [LICENSE](LICENSE).
