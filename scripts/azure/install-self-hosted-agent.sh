#!/usr/bin/env bash

set -euo pipefail

if [[ ${EUID} -ne 0 ]]; then
  echo "Run this script as root or with sudo." >&2
  exit 1
fi

: "${AZP_URL:?Set AZP_URL to your Azure DevOps organization URL.}"
: "${AZP_TOKEN:?Set AZP_TOKEN to a Personal Access Token with agent pool permissions.}"

AZP_POOL="${AZP_POOL:-self-hosted-linux-agents}"
AZP_AGENT_NAME="${AZP_AGENT_NAME:-$(hostname)-lgtm-agent}"
AZP_WORK="${AZP_WORK:-_work}"
AGENT_VERSION="${AGENT_VERSION:-3.248.0}"
AGENT_HOME="${AGENT_HOME:-/opt/azdo-agent}"
AGENT_USER="${AGENT_USER:-azureagent}"

apt-get update
apt-get install -y curl jq git docker.io ca-certificates

if ! dpkg -s libicu70 >/dev/null 2>&1 && ! dpkg -s libicu74 >/dev/null 2>&1; then
  apt-cache show libicu74 >/dev/null 2>&1 && apt-get install -y libicu74 || apt-get install -y libicu70
fi

if ! id "${AGENT_USER}" >/dev/null 2>&1; then
  useradd --create-home --shell /bin/bash "${AGENT_USER}"
fi

usermod -aG docker "${AGENT_USER}"

mkdir -p "${AGENT_HOME}"
cd "${AGENT_HOME}"

if [[ ! -f ./config.sh ]]; then
  curl -fsSL -o agent.tar.gz "https://vstsagentpackage.azureedge.net/agent/${AGENT_VERSION}/vsts-agent-linux-x64-${AGENT_VERSION}.tar.gz"
  tar zxvf agent.tar.gz
  rm -f agent.tar.gz
fi

chown -R "${AGENT_USER}:${AGENT_USER}" "${AGENT_HOME}"

runuser -u "${AGENT_USER}" -- ./config.sh --unattended \
  --agent "${AZP_AGENT_NAME}" \
  --url "${AZP_URL}" \
  --auth pat \
  --token "${AZP_TOKEN}" \
  --pool "${AZP_POOL}" \
  --work "${AZP_WORK}" \
  --replace \
  --acceptTeeEula

./svc.sh install "${AGENT_USER}"
./svc.sh start

echo "Azure DevOps agent '${AZP_AGENT_NAME}' is online in pool '${AZP_POOL}'."
