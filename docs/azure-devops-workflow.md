# Azure DevOps CI/CD Automation & Observability Platform Workflow

This repository now includes the delivery assets needed to support an Azure DevOps based workflow around the LGTM stack deployment.

## Azure Boards Mapping

Use Azure Boards to track the platform delivery with the following hierarchy:

- Epic: Azure DevOps CI/CD Automation & Observability Platform
- Feature: Kubernetes LGTM Stack Deployment
- Feature: Azure DevOps CI/CD Automation
- Feature: Self-Hosted Linux Agent Platform
- Feature: Secure Reverse Proxy Exposure
- Task: Create validation pipeline
- Task: Build Helm utility image
- Task: Deploy stack to dev AKS cluster
- Task: Add smoke tests for Grafana, Loki, Tempo, and Mimir
- Task: Provision Azure VM and register self-hosted agent
- Task: Deploy Nginx or Apache reverse proxy

Recommended workflow:

1. Create an Epic for the platform.
2. Break features into environment-specific or capability-specific slices.
3. Link code branches and pull requests to Tasks from Azure Boards.
4. Use sprint boards to track pipeline, infrastructure, and observability work separately.

## Self-Hosted Linux Agents

Files:

- `infra/azure/agent-vm.bicep`
- `scripts/azure/install-self-hosted-agent.sh`

Suggested rollout:

1. Deploy an Ubuntu VM with the Bicep template.
2. SSH into the VM and export `AZP_URL` and `AZP_TOKEN`.
3. Run `sudo ./scripts/azure/install-self-hosted-agent.sh`.
4. Confirm the machine appears in the `self-hosted-linux-agents` pool.

The agent bootstrap installs Docker and registers the machine with Azure DevOps so deployment stages can execute with cluster-specific credentials and network access.

## Multi-Stage Pipeline

Primary file:

- `azure-pipelines.yml`

Templates:

- `.azuredevops/pipelines/templates/validate.yml`
- `.azuredevops/pipelines/templates/build-image.yml`
- `.azuredevops/pipelines/templates/deploy-stack.yml`
- `.azuredevops/pipelines/templates/smoke-test.yml`
- `scripts/deploy-proxy.sh`

Stage flow:

1. Validate repository structure and YAML assets.
2. Build and push the Helm tooling image from `Dockerfile.helm`.
3. Deploy the LGTM stack to Kubernetes from the self-hosted Linux agent pool.
4. Optionally deploy the selected reverse proxy into the same namespace.
5. Run smoke tests against the target namespace after rollout.

Useful pipeline variables:

- `agentPoolName`: self-hosted pool used for cluster-connected jobs
- `namespace`: target Kubernetes namespace
- `releasePrefix`: Helm release prefix used by the stack
- `enableProxy`: `true` to deploy Nginx or Apache during the deployment stage
- `proxyType`: `nginx` or `apache`

Required service connections:

- Azure Container Registry service connection
- Kubernetes or AKS service connection

## Reverse Proxy and Load Balancing

Files:

- `deploy/proxy/nginx/nginx.conf`
- `deploy/proxy/nginx/k8s.yaml`
- `deploy/proxy/apache/httpd.conf`
- `deploy/proxy/apache/k8s.yaml`

Both proxy options expose Grafana and the Minio console behind a Kubernetes `LoadBalancer` service with two replicas for basic traffic distribution. Adjust namespaces and upstream service names if you deploy with a different `RELEASE_PREFIX` or namespace.

Recommended deployment command for Linux runners:

```bash
export NAMESPACE=observability
export RELEASE_PREFIX=ltgm
./scripts/deploy-proxy.sh nginx
```
