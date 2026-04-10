#!/usr/bin/env bash
set -euo pipefail

# Скрипт рассчитан на уже поднятый пустой Minikube.

MINIKUBE_PROFILE="${MINIKUBE_PROFILE:-minikube}"
CLUSTER_NAME="${CLUSTER_NAME:-minikube}"
CA_CRT="${HOME}/.minikube/ca.crt"
CA_KEY="${HOME}/.minikube/ca.key"
OUT_DIR="${OUT_DIR:-$(pwd)/users}"

mkdir -p "${OUT_DIR}"

create_user() {
  local user_name="$1"
  local group_name="$2"

  openssl genrsa -out "${OUT_DIR}/${user_name}.key" 2048 >/dev/null 2>&1

  openssl req -new \
    -key "${OUT_DIR}/${user_name}.key" \
    -out "${OUT_DIR}/${user_name}.csr" \
    -subj "/CN=${user_name}/O=${group_name}" >/dev/null 2>&1

  openssl x509 -req \
    -in "${OUT_DIR}/${user_name}.csr" \
    -CA "${CA_CRT}" \
    -CAkey "${CA_KEY}" \
    -CAcreateserial \
    -out "${OUT_DIR}/${user_name}.crt" \
    -days 365 >/dev/null 2>&1

  kubectl config set-cluster "${CLUSTER_NAME}" \
    --server="${SERVER}" \
    --certificate-authority="${CA_CRT}" \
    --embed-certs=true \
    --kubeconfig="${OUT_DIR}/${user_name}.kubeconfig" >/dev/null

  kubectl config set-credentials "${user_name}" \
    --client-certificate="${OUT_DIR}/${user_name}.crt" \
    --client-key="${OUT_DIR}/${user_name}.key" \
    --embed-certs=true \
    --kubeconfig="${OUT_DIR}/${user_name}.kubeconfig" >/dev/null

  kubectl config set-context "${user_name}@${CLUSTER_NAME}" \
    --cluster="${CLUSTER_NAME}" \
    --user="${user_name}" \
    --kubeconfig="${OUT_DIR}/${user_name}.kubeconfig" >/dev/null

  kubectl config use-context "${user_name}@${CLUSTER_NAME}" \
    --kubeconfig="${OUT_DIR}/${user_name}.kubeconfig" >/dev/null

  echo "Создан пользователь ${user_name} (group=${group_name})"
}

# Создание пользователей
create_user "alice-platform" "platform-admins"
create_user "ivan-security" "security-auditors"
create_user "olga-viewer" "cluster-viewers"
create_user "petr-sales-ops" "sales-operators"
create_user "maria-tenant-ops" "tenant-operators"
create_user "fedor-finance-ops" "finance-operators"
create_user "daria-data-ops" "data-operators"

echo "Готово. kubeconfig-файлы лежат в ${OUT_DIR}"
