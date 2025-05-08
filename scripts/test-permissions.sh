#!/bin/bash

echo "Создаем тестовый ConfigMap в пространстве имен rbac-demo"
kubectl create configmap test-config -n rbac-demo --from-literal=key=value

echo -e "\n=== Проверка прав пользователя reader ==="
echo -e "\nПопытка чтения ConfigMap:"
kubectl --kubeconfig=./reader-kubeconfig.yaml get configmap test-config -n rbac-demo
echo -e "\nПопытка создания ConfigMap (должна завершиться ошибкой):"
kubectl --kubeconfig=./reader-kubeconfig.yaml create configmap reader-config -n rbac-demo --from-literal=key=value

echo -e "\n=== Проверка прав пользователя writer ==="
echo -e "\nПопытка чтения ConfigMap:"
kubectl --kubeconfig=./writer-kubeconfig.yaml get configmap test-config -n rbac-demo
echo -e "\nПопытка создания ConfigMap:"
kubectl --kubeconfig=./writer-kubeconfig.yaml create configmap writer-config -n rbac-demo --from-literal=key=value

echo -e "\n=== Проверка прав пользователя admin ==="
echo -e "\nПопытка чтения ConfigMap:"
kubectl --kubeconfig=./admin-kubeconfig.yaml get configmap test-config -n rbac-demo
echo -e "\nПопытка создания ConfigMap:"
kubectl --kubeconfig=./admin-kubeconfig.yaml create configmap admin-config -n rbac-demo --from-literal=key=value
echo -e "\nПопытка чтения узлов кластера (cluster-wide ресурс):"
kubectl --kubeconfig=./admin-kubeconfig.yaml get nodes
