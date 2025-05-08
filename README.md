# Настройка RBAC в Kubernetes

В этом проекте реализована настройка прав доступа в Kubernetes через RBAC модель и созданы kubeconfig файлы с разными ролями.

## Созданные ресурсы

1. **Пространство имен**: `rbac-demo`

2. **Сервисные аккаунты**:
   - `reader-user` - пользователь с правами только на чтение
   - `writer-user` - пользователь с правами на чтение и запись
   - `admin-user` - пользователь с правами администратора

3. **Роли и привязки ролей**:
   - `reader-role` (Role) - права только на чтение ресурсов в пространстве имен `rbac-demo`
   - `writer-role` (Role) - права на чтение и запись ресурсов в пространстве имен `rbac-demo`
   - `admin-role` (ClusterRole) - полные права на все ресурсы во всех пространствах имен

4. **Kubeconfig файлы**:
   - `reader-kubeconfig.yaml` - конфигурация для пользователя с правами только на чтение
   - `writer-kubeconfig.yaml` - конфигурация для пользователя с правами на чтение и запись
   - `admin-kubeconfig.yaml` - конфигурация для пользователя с правами администратора

## Использование kubeconfig файлов

Для использования созданных kubeconfig файлов выполните следующие команды:

### Пользователь с правами только на чтение:
```bash
kubectl --kubeconfig=reader-kubeconfig.yaml get pods -n rbac-demo
```

### Пользователь с правами на чтение и запись:
```bash
kubectl --kubeconfig=writer-kubeconfig.yaml get pods -n rbac-demo
kubectl --kubeconfig=writer-kubeconfig.yaml create deployment nginx --image=nginx -n rbac-demo
```

### Пользователь с правами администратора:
```bash
kubectl --kubeconfig=admin-kubeconfig.yaml get pods --all-namespaces
kubectl --kubeconfig=admin-kubeconfig.yaml get nodes
```

## Тестирование прав доступа

Для тестирования прав доступа можно использовать скрипт `scripts/test-permissions.sh`, который проверяет возможности каждого пользователя.
