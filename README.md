# Cloud-Native DevOps Observability Platform: Observability-as-Code

[![TDC](https://img.shields.io/badge/TDC-Workshop-FF6B6B?style=for-the-badge&logo=data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHBhdGggZD0iTTEyIDJMMTMuMDkgOC4yNkwyMSA5TDEzLjA5IDE1Ljc0TDEyIDIyTDEwLjkxIDE1Ljc0TDMgOUwxMC45MSA4LjI2TDEyIDJaIiBmaWxsPSJ3aGl0ZSIvPgo8L3N2Zz4K)](https://thedevconf.com)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-v1.24+-326CE5?style=flat-square&logo=kubernetes&logoColor=white)](https://kubernetes.io/)
[![Grafana](https://img.shields.io/badge/Grafana-10.x-F46800?style=flat-square&logo=grafana&logoColor=white)](https://grafana.com/)
[![Docker](https://img.shields.io/badge/Docker-Compatible-2496ED?style=flat-square&logo=docker&logoColor=white)](https://www.docker.com/)
[![Helm](https://img.shields.io/badge/Helm-v3.x-0F1689?style=flat-square&logo=helm&logoColor=white)](https://helm.sh/)
[![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)](LICENSE)
[![Brazil](https://img.shields.io/badge/Made_in-Brazil-009739?style=for-the-badge&logo=data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjQiIGhlaWdodD0iMjQiIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0ibm9uZSIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KPHJlY3Qgd2lkdGg9IjI0IiBoZWlnaHQ9IjI0IiBmaWxsPSIjMDA5NzM5Ii8+Cjwvc3ZnPgo=)](#)

🇧🇷 **Created for TDC (The Developers Conference) Workshop Attendees**

A complete, lightweight, cloud-native observability stack optimized for single-node Kubernetes environments. This project was designed for the **Cloud Native Observability Workshop** at TDC Brazil, providing workshop attendees with a hands-on learning environment to explore the LGTM stack.

Perfect for learning, experimentation, and understanding how modern observability works in cloud-native environments.

> **✅ Cross-Platform Validated**: All PowerShell scripts have been tested and verified to work on both Linux (Ubuntu with PowerShell 7.5+) and Windows environments, ensuring consistent functionality across platforms.

## 🏗️ Architecture

**LGTM Stack Components:**
- **L**oki - Log aggregation system
- **G**rafana - Visualization and dashboards
- **T**empo - Distributed tracing system
- **M**imir - Metrics storage (Prometheus-compatible)

**Supporting Components:**
- **Alloy** - Unified observability data collector (Grafana Agent)
- **Minio** - Object storage backend (S3-compatible)
- **Kube-state-metrics** - Kubernetes cluster state metrics
- **Node-exporter** - System-level metrics (Docker Desktop compatible)

```
┌────────────────────────────────────────────────────────────┐
│                 Alloy (Data Collector)                     │
│       Collects Metrics, Logs & Traces from Kubernetes      │
└─────────────────────────────┬──────────────────────────────┘
                              |
                              |
                              |
┌──────────────────────── LGTM Stack ────────────────────────┐
│                                                            │
│          ┌─────────────────────────────────────────┐       │
│          │             Grafana (G)                 │       │
│          │        (Visualization Layer)            │       │
│          └─────────┬─────────┬─────────┬───────────┘       │
│                    │         │         │                   │
│        ┌───────────┴──┐ ┌────┴────┐ ┌──┴──────────────┐    │
│        │   Loki (L)   │ │Mimir (M)│ │    Tempo (T)    │    │
│        │   (Logs)     │ │(Metrics)│ │   (Traces)      │    │
│        └──────┬───────┘ └────┬────┘ └──┬──────────────┘    │
│               │              │         │                   │
└───────────────┼──────────────┼─────────┼───────────────────┘
                │              │         │
                └──────────┐   │  ┌──────┘
                           │   │  │
            ┌──────────────┴───┴──┴───────┐
            │     Minio (S3 Storage)      │
            └─────────────────────────────┘
```

## 🎯 Features

### 🛠️ Engineering Highlights
*   **Cross-Platform Parity**: Unified automation suite (Bash + PowerShell 7) providing a consistent interface across Linux, Windows, and macOS.
*   **Portable Deployment Engine**: A custom "Helm-in-Docker" wrapper ensures dependency-free CI/CD executions and local setups, eliminating "works on my machine" issues.
*   **Environment Intelligence**: Automated logic detects host environments (e.g., Docker Desktop vs. Cloud K8s) to dynamically adjust `node-exporter` configurations and mount points.
*   **Storage Abstraction**: Integrated **Minio** S3-compatible storage to simulate production-grade object storage backends for telemetry data.
*   **Unified Telemetry Orchestration**: Leverages **Grafana Alloy** (the modern collector) to aggregate logs, metrics, and traces into a single pipeline.
*   **Observability-as-Code**: Pre-provisioned dashboards and datasources via Kubernetes Sidecars and ConfigMaps for immediate "Day 0" visibility.

### 🚀 Core Capabilities
- **Loki**: Scalable, multi-tenant log aggregation system.
- **Grafana**: Centralized visualization with pre-configured Kubernetes-native dashboards.
- **Tempo**: High-volume, low-dependency distributed tracing backend.
- **Mimir**: Horizontally scalable, long-term storage for Prometheus metrics.
- **Resource Efficiency**: Tuned for single-node environments (Minikube, Kind, Docker Desktop).
- **Adaptive Monitoring**: Auto-discovery of cluster components and application metrics.

- **Working Dashboards**: Fixed Kubernetes monitoring with correct metric queries
- **Kubernetes Native**: Automatic discovery and monitoring of cluster components
- **Easy Deployment**: One-script installation with proper dependency ordering
- **Production Ready**: Extensive production guidance in configuration comments

## 📋 Prerequisites

| Requirement | Version | Notes |
| :--- | :--- | :--- |
| **Kubernetes** | 1.24+ | Tested on Docker Desktop, Kind, and Minikube |
| **kubectl** | Latest | Must be configured to your target cluster |
| **PowerShell** | 7.0+ | **Required for Windows users** (cross-platform compatible) |
| **Helm** | 3.x | Optional if Docker is installed (uses containerized Helm) |
| **Docker** | Latest | Required for "Containerized Helm" mode |

> **Windows Note**: Windows PowerShell 5.1 is **not supported**. Please install PowerShell 7+.

### 🔄 Flexible Helm Requirements

The installation script automatically detects your environment:

1.  **Local Helm**: Uses your local binary for maximum performance.
2.  **Containerized Helm**: If Helm is missing but Docker is present, it uses `alpine/helm` to execute deployment. This is ideal for ephemeral CI/CD agents or clean local environments.

### Resource Recommendations
*   **CPU**: 4 Cores
*   **RAM**: 8GB (6GB Minimum)
*   **Disk**: 15GB

## 🚀 Quick Start

### 1. Clone and Navigate

```bash
git clone https://github.com/AMANPUSHP23/cloud-native-devops-observability-platform
cd cloud-native-devops-observability-platform
```

### 2. Install the Stack

**Linux/macOS/WSL (Bash):**
```bash
cd scripts
./install.sh
```

**Windows/Linux/macOS (PowerShell 7+):**
```powershell
cd scripts
./install.ps1        # Linux/macOS
.\install.ps1       # Windows
```

**Note**: PowerShell scripts work on all platforms with PowerShell 7+

### 3. Access Applications

| App | URL (Local) | Credentials |
| :--- | :--- | :--- |
| **Grafana** | http://localhost:32000 | `admin` / `admin123` |
| **Minio** | http://localhost:9001* | `admin` / `password123` |

*\*Minio Console usually requires port-forward: `kubectl port-forward svc/ltgm-minio-console 9001:9001`*

## 📊 Resource Usage

Each component is configured with minimal resource requests suitable for development:

| Component | CPU Request | Memory Request | CPU Limit | Memory Limit |
|-----------|-------------|----------------|-----------|--------------|
| Minio     | 100m        | 128Mi          | 500m      | 512Mi        |
| Loki      | 100m        | 256Mi          | 500m      | 512Mi        |
| Tempo     | 100m        | 256Mi          | 500m      | 512Mi        |
| Mimir     | 200m        | 512Mi          | 1000m     | 1Gi          |
| Alloy     | 100m        | 256Mi          | 500m      | 512Mi        |
| Grafana   | 100m        | 256Mi          | 500m      | 512Mi        |
| Kube-state-metrics | 50m | 128Mi         | 200m      | 256Mi        |
| Node-exporter | 50m      | 128Mi          | 200m      | 256Mi        |
| **Total** | **800m**    | **1920Mi**     | **3900m** | **4096Mi**   |

## 🔧 Configuration

### Environment Variables

You can customize the deployment using environment variables:

- **NAMESPACE**: Target Kubernetes namespace (default: `default`)
- **RELEASE_PREFIX**: Prefix for all Helm releases (default: `ltgm`)
- **HELM_TIMEOUT**: Timeout for Helm install/upgrade operations (default: `10m`)

**Applying custom settings (PowerShell Example):**
```powershell
$env:NAMESPACE = "observability"
$env:RELEASE_PREFIX = "dev-stack"
.\install.ps1       # Windows
```

### Custom Values

Each component can be customized by editing the values files in the `values/` directory:

- `values/minio-values.yaml` - Minio S3 storage configuration
- `values/loki-distributed-values.yaml` - Loki log aggregation configuration
- `values/tempo-distributed-values.yaml` - Tempo distributed tracing configuration
- `values/mimir-distributed-values.yaml` - Mimir metrics storage configuration
- `values/alloy-values.yaml` - Alloy data collector configuration
- `values/grafana-values.yaml` - Grafana visualization configuration
- `values/kube-state-metrics-values.yaml` - Kubernetes state metrics configuration
- `values/kubernetes-dashboards-configmap.yaml` - Custom Kubernetes dashboards
- `values/node-exporter-values.yaml` - Node-exporter for standard Kubernetes (Helm)
- `values/node-exporter-docker-desktop-daemonset.yaml` - Node-exporter for Docker Desktop

### Node-Exporter Deployment Options

The installation script automatically detects your Kubernetes environment:

**Docker Desktop**: Uses custom DaemonSet (`node-exporter-docker-desktop-daemonset.yaml`)
- Removes mount propagation settings that cause issues on Docker Desktop
- Disables problematic collectors (hwmon, thermal_zone, powersupply)
- Required for proper node metrics collection on Docker Desktop

**Standard Kubernetes**: Uses Helm chart (`node-exporter-values.yaml`)
- Full mount propagation support for complete system metrics
- All collectors enabled for comprehensive monitoring
- Suitable for cloud providers, bare metal, and standard K8s distributions

**Manual Override**:
```bash
# Force Docker Desktop mode
kubectl apply -f values/node-exporter-docker-desktop-daemonset.yaml

# Force Helm chart mode
helm install ltgm-node-exporter prometheus-community/prometheus-node-exporter \
  -f values/node-exporter-values.yaml
```

### 🐳 Containerized Helm Usage

If you need to run Helm commands manually without local installation:

**Linux/macOS/WSL (Bash):**
```bash
# Use the containerized Helm wrapper
./scripts/helm-container.sh version
./scripts/helm-container.sh repo list
./scripts/helm-container.sh list -A

# Test cluster connectivity
./scripts/helm-container.sh --test-connection

# Pre-pull container images
./scripts/helm-container.sh --pull-images

# Run kubectl in container
./scripts/helm-container.sh --kubectl get nodes
```

**Any Platform (PowerShell 7+):**
```powershell
# Use the containerized Helm wrapper (works on Windows/Linux/macOS)
./scripts/helm-container.ps1 version           # Linux/macOS
.\scripts\helm-container.ps1 version           # Windows

# Test cluster connectivity
./scripts/helm-container.ps1 --test-connection  # Linux/macOS
.\scripts\helm-container.ps1 --test-connection  # Windows

# Pre-pull container images
./scripts/helm-container.ps1 --pull-images

# Run kubectl in container
./scripts/helm-container.ps1 --kubectl get nodes
```

**Benefits of Containerized Helm:**
- No need to install Helm locally
- Consistent Helm version across environments
- Isolated execution environment
- Automatically mounts kubeconfig and project files
- Works on any system with Docker installed

## 🛠️ Usage Examples

### Sending Logs to Loki

Using Promtail (or any log shipper):

```yaml
clients:
  - url: http://ltgm-loki-loki-distributed-gateway.default.svc.cluster.local:80/loki/api/v1/push
```

### Sending Traces to Tempo

Using OpenTelemetry:

```yaml
exporters:
  otlp:
    endpoint: http://ltgm-tempo-distributor.default.svc.cluster.local:4317
    tls:
      insecure: true
```

Using Jaeger:

```yaml
jaeger:
  collector:
    endpoint: http://ltgm-tempo-distributor.default.svc.cluster.local:14268/api/traces
```

**Note**: Service names follow the pattern `{release-prefix}-{component}-{service-type}`. Adjust according to your `RELEASE_PREFIX` (default: `ltgm`).

### Querying in Grafana

1. **Metrics (Mimir)**: Use PromQL queries like `rate(container_cpu_usage_seconds_total[5m])`
2. **Logs (Loki)**: Use LogQL queries like `{job="my-app"} |= "error"`
3. **Traces (Tempo)**: Search by TraceID, service name, or duration
4. **Correlation**: Click from logs to traces using TraceID correlation

### Automatic Data Collection

Alloy automatically collects:
- **Kubernetes Metrics**: Node, pod, container metrics from cAdvisor and kubelet
- **Cluster State**: Pod, service, deployment state from kube-state-metrics
- **System Metrics**: CPU, memory, disk, network from node-exporter
- **Application Metrics**: From pods with `prometheus.io/scrape: "true"` annotation
- **System Logs**: From all Kubernetes pods and containers
- **Traces**: Via OTLP endpoints (4317/4318)

## 🔍 Troubleshooting

### Common Issues

**Pods not starting:**
```bash
kubectl get pods -n default
kubectl describe pod <pod-name> -n default
kubectl logs <pod-name> -n default
```

**Storage issues:**
```bash
kubectl get pvc -n default
kubectl get storageclass
```

**Network connectivity:**
```bash
kubectl get svc -n default
kubectl port-forward svc/<service-name> <local-port>:<service-port> -n default
```

### Resource Constraints

If you encounter resource issues:

1. **Increase resource limits** in values files
2. **Add more memory/CPU** to your Kubernetes cluster
3. **Disable unused features** in component configurations

### Storage Issues

Minio buckets should be created automatically. If not:

```bash
kubectl port-forward svc/ltgm-minio-console 9001:9001 -n default
# Access http://localhost:9001 and create buckets: loki, tempo
```

### Dashboard Issues

If Kubernetes dashboards show no data:

1. **Check metrics collection**:
   ```bash
   kubectl logs -l app.kubernetes.io/name=alloy -n default
   kubectl get pods -l app.kubernetes.io/name=kube-state-metrics -n default
   kubectl get pods -l app.kubernetes.io/name=node-exporter -n default
   ```

2. **Verify dashboards loaded**:
   ```bash
   kubectl logs -l app.kubernetes.io/name=grafana -c grafana-sc-dashboard -n default
   ```

3. **Update dashboards**:

   **Linux/macOS/WSL (Bash):**
   ```bash
   cd scripts
   ./update-grafana-dashboards.sh
   ```

   **Any Platform (PowerShell 7+):**
   ```powershell
   cd scripts
   ./update-grafana-dashboards.ps1     # Linux/macOS
   .\update-grafana-dashboards.ps1     # Windows
   ```

4. **Check metric availability in Grafana**:
   - Go to Explore → Mimir datasource
   - Try queries like: `kube_pod_info`, `container_cpu_usage_seconds_total`, `node_memory_MemTotal_bytes`

### Containerized Helm Issues

If you encounter problems with containerized Helm:

1. **Check Docker status**:
   ```bash
   docker info
   docker images | grep helm
   ```

2. **Test containerized Helm directly**:

   **Linux/macOS/WSL (Bash):**
   ```bash
   ./scripts/helm-container.sh --test-connection
   ./scripts/helm-container.sh version
   ```

   **Any Platform (PowerShell 7+):**
   ```powershell
   ./scripts/helm-container.ps1 --test-connection  # Linux/macOS
   .\scripts\helm-container.ps1 --test-connection  # Windows
   ./scripts/helm-container.ps1 version
   .\scripts\helm-container.ps1 version
   ```

3. **Pre-pull images manually**:
   ```bash
   docker pull alpine/helm:3.13.2
   docker pull bitnami/kubectl:latest
   ```

4. **Check kubeconfig access**:

   **Linux/macOS/WSL (Bash):**
   ```bash
   ./scripts/helm-container.sh --kubectl cluster-info
   ```

   **Any Platform (PowerShell 7+):**
   ```powershell
   ./scripts/helm-container.ps1 --kubectl cluster-info   # Linux/macOS
   .\scripts\helm-container.ps1 --kubectl cluster-info   # Windows
   ```

## 📁 Project Structure

```
cloud-native-lgtm-stack/
├── README.md
├── values/
│   ├── minio-values.yaml                           # Minio S3 storage
│   ├── loki-distributed-values.yaml                # Loki log aggregation
│   ├── tempo-distributed-values.yaml               # Tempo distributed tracing
│   ├── mimir-distributed-values.yaml               # Mimir metrics storage
│   ├── alloy-values.yaml                           # Alloy data collector
│   ├── grafana-values.yaml                         # Grafana visualization
│   ├── kube-state-metrics-values.yaml              # Kubernetes state metrics
│   ├── kubernetes-dashboards-configmap.yaml        # Custom K8s dashboards
│   ├── node-exporter-values.yaml                   # Node-exporter (Helm chart)
│   └── node-exporter-docker-desktop-daemonset.yaml # Node-exporter (Docker Desktop)
├── scripts/
│   ├── install.sh                                  # Bash: Linux/macOS/WSL installation
│   ├── install.ps1                                 # PowerShell 7+: Cross-platform installation
│   ├── uninstall.sh                               # Bash: Complete cleanup
│   ├── uninstall.ps1                              # PowerShell 7+: Cross-platform cleanup
│   ├── update-grafana-dashboards.sh               # Bash: Dashboard updates
│   ├── update-grafana-dashboards.ps1              # PowerShell 7+: Cross-platform dashboard updates
│   ├── helm-container.sh                          # Bash: Containerized Helm wrapper
│   ├── helm-container.ps1                         # PowerShell 7+: Cross-platform Helm wrapper
│   ├── helm-utils.sh                              # Bash: Helm detection utilities
│   └── helm-utils.ps1                             # PowerShell 7+: Cross-platform Helm utilities
└── docs/                                           # Additional documentation
```

## 🗑️ Cleanup

To completely remove the stack:

**Linux/macOS/WSL (Bash):**
```bash
cd scripts
./uninstall.sh
```

**Any Platform (PowerShell 7+):**
```powershell
cd scripts
./uninstall.ps1        # Linux/macOS
.\uninstall.ps1       # Windows
```

This will:
1. Uninstall all Helm releases
2. Optionally remove persistent volume claims
3. Optionally remove the namespace

## 🔒 Production Deployment Guide

This stack is configured for **LAB/TESTING environments** with extensive production guidance in configuration comments.

### 📝 Configuration Files Comments

Each `.yaml` file contains detailed comments with:
- **LAB/TESTING**: Current settings explanation
- **PRODUCTION**: Recommended changes for production use
- **Security considerations** for each component
- **Resource scaling guidance** based on workload

Look for comments like:
```yaml
replicas: 1                     # PRODUCTION: Consider 2+ for HA with proper storage
admin_password: "admin123"       # PRODUCTION: Use strong password + secrets
insecure_skip_verify = true      // PRODUCTION: Use proper TLS verification
```

### 🚀 Production Checklist

**Security & Authentication**:
- [ ] Change all default passwords (Grafana, Minio)
- [ ] Enable TLS/SSL for all component communications
- [ ] Configure proper authentication (LDAP/OAuth for Grafana)
- [ ] Use Kubernetes secrets instead of plain text passwords
- [ ] Enable proper TLS certificate verification
- [ ] Configure network policies for component isolation

**High Availability & Storage**:
- [ ] Enable persistence for Grafana dashboards/settings
- [ ] Configure distributed mode for Minio (multiple instances)
- [ ] Scale replica counts for critical components (2+)
- [ ] Use high-performance storage classes for data persistence
- [ ] Configure resource quotas and limits appropriately

**Monitoring & Observability**:
- [ ] Enable ServiceMonitor for Prometheus scraping
- [ ] Configure proper resource requests/limits based on usage
- [ ] Set up alerting rules and notification channels
- [ ] Configure log retention policies
- [ ] Enable trace sampling for high-traffic applications

**Network & Access**:
- [ ] Replace NodePort services with Ingress + TLS
- [ ] Configure proper load balancers for external access
- [ ] Set up DNS names instead of IP addresses
- [ ] Enable ingress controllers with SSL termination

**Node-Exporter Specific**:
- [ ] Review security contexts and user permissions
- [ ] Configure node selectors for worker-only deployment
- [ ] Enable Pod Security Policies if required
- [ ] Review host volume mount security implications

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with Minikube
5. Submit a pull request

## 📚 Additional Resources

- [Loki Documentation](https://grafana.com/docs/loki/)
- [Tempo Documentation](https://grafana.com/docs/tempo/)
- [Grafana Documentation](https://grafana.com/docs/grafana/)
- [Minio Documentation](https://min.io/docs/)
- [Helm Charts Documentation](https://helm.sh/docs/chart_template_guide/)

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For issues and questions:
1. Check the troubleshooting section above
2. Review component logs using kubectl
3. Open an issue in this repository

---

**Happy Observing! 📊🔍**
