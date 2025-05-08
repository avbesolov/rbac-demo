#!/bin/bash

echo "Создаем тестовый ConfigMap в пространстве имен rbac-demo"
kubectl create configmap test-config -n rbac-demo --from-literal=key=value

echo -e "\n=== Проверка прав пользователя reader ==="
echo "Попытка чтения ConfigMap:"
kubectl --kubeconfig=rbac-demo/reader-kubeconfig.yaml get configmap test-config -n rbac-demo
echo "Попытка создания ConfigMap (должна завершиться ошибкой):"
kubectl --kubeconfig=rbac-demo/reader-kubeconfig.yaml create configmap reader-config -n rbac-demo --from-literal=key=value

echo -e "\n=== Проверка прав пользователя writer ==="
echo "Попытка чтения ConfigMap:"
kubectl --kubeconfig=rbac-demo/writer-kubeconfig.yaml get configmap test-config -n rbac-demo
echo "Попытка создания ConfigMap:"
kubectl --kubeconfig=rbac-demo/writer-kubeconfig.yaml create configmap writer-config -n rbac-demo --from-literal=key=value

echo -e "\n=== Проверка прав пользователя admin ==="
echo "Попытка чтения ConfigMap:"
kubectl --kubeconfig=rbac-demo/admin-kubeconfig.yaml get configmap test-config -n rbac-demo
echo "Попытка создания ConfigMap:"
kubectl --kubeconfig=rbac-demo/admin-kubeconfig.yaml create configmap admin-config -n rbac-demo --from-literal=key=value
echo "Попытка чтения узлов кластера (cluster-wide ресурс):"
kubectl --kubeconfig=rbac-demo/admin-kubeconfig.yaml get nodes
