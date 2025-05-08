#!/bin/bash

# Получаем информацию о кластере
CLUSTER_NAME=$(kubectl config view --minify -o jsonpath='{.clusters[0].name}')
CLUSTER_SERVER=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')
CLUSTER_CA=$(kubectl get secret -n rbac-demo reader-user-token -o jsonpath='{.data.ca\.crt}')

# Создаем kubeconfig для reader
READER_TOKEN=$(kubectl get secret -n rbac-demo reader-user-token -o jsonpath='{.data.token}' | base64 -d)
cat > rbac-demo/reader-kubeconfig.yaml << EOF
apiVersion: v1
kind: Config
clusters:
- name: ${CLUSTER_NAME}
  cluster:
    server: ${CLUSTER_SERVER}
    certificate-authority-data: ${CLUSTER_CA}
users:
- name: reader-user
  user:
    token: ${READER_TOKEN}
contexts:
- name: reader-context
  context:
    cluster: ${CLUSTER_NAME}
    user: reader-user
    namespace: rbac-demo
current-context: reader-context
EOF

# Создаем kubeconfig для writer
WRITER_TOKEN=$(kubectl get secret -n rbac-demo writer-user-token -o jsonpath='{.data.token}' | base64 -d)
cat > rbac-demo/writer-kubeconfig.yaml << EOF
apiVersion: v1
kind: Config
clusters:
- name: ${CLUSTER_NAME}
  cluster:
    server: ${CLUSTER_SERVER}
    certificate-authority-data: ${CLUSTER_CA}
users:
- name: writer-user
  user:
    token: ${WRITER_TOKEN}
contexts:
- name: writer-context
  context:
    cluster: ${CLUSTER_NAME}
    user: writer-user
    namespace: rbac-demo
current-context: writer-context
EOF

# Создаем kubeconfig для admin
ADMIN_TOKEN=$(kubectl get secret -n rbac-demo admin-user-token -o jsonpath='{.data.token}' | base64 -d)
cat > rbac-demo/admin-kubeconfig.yaml << EOF
apiVersion: v1
kind: Config
clusters:
- name: ${CLUSTER_NAME}
  cluster:
    server: ${CLUSTER_SERVER}
    certificate-authority-data: ${CLUSTER_CA}
users:
- name: admin-user
  user:
    token: ${ADMIN_TOKEN}
contexts:
- name: admin-context
  context:
    cluster: ${CLUSTER_NAME}
    user: admin-user
    namespace: rbac-demo
current-context: admin-context
EOF

echo "Kubeconfig файлы созданы в директории rbac-demo/"
