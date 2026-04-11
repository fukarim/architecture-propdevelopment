#!/usr/bin/env bash
set -euo pipefail

# Привязка групп пользователей к ролям Kubernetes RBAC.

kubectl apply -f - <<'YAML'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: pd-platform-admins-binding
subjects:
  - kind: Group
    name: platform-admins
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: pd-platform-admin
  apiGroup: rbac.authorization.k8s.io
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: pd-security-auditors-binding
subjects:
  - kind: Group
    name: security-auditors
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: pd-security-auditor
  apiGroup: rbac.authorization.k8s.io
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: pd-cluster-viewers-binding
subjects:
  - kind: Group
    name: cluster-viewers
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: pd-cluster-viewer
  apiGroup: rbac.authorization.k8s.io
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: pd-sales-operators-binding
  namespace: sales
subjects:
  - kind: Group
    name: sales-operators
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: pd-namespace-operator
  apiGroup: rbac.authorization.k8s.io
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: pd-tenant-operators-binding
  namespace: tenant
subjects:
  - kind: Group
    name: tenant-operators
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: pd-namespace-operator
  apiGroup: rbac.authorization.k8s.io
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: pd-finance-operators-binding
  namespace: finance
subjects:
  - kind: Group
    name: finance-operators
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: pd-namespace-operator
  apiGroup: rbac.authorization.k8s.io
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: pd-data-operators-binding
  namespace: data
subjects:
  - kind: Group
    name: data-operators
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: pd-namespace-operator
  apiGroup: rbac.authorization.k8s.io
YAML
