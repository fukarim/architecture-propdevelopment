# Таблица ролей Kubernetes RBAC для PropDevelopment

| Роль | Права роли | Группы пользователей |
| --- | --- | --- |
| `pd-platform-admin` | Полный административный доступ к кластеру: управление namespace, workloads, RBAC, secrets, configmaps, ingress, jobs, storage, service accounts. Используется только для платформенных операций и аварийного администрирования. | Платформенная команда, ведущие DevOps (`platform-admins`) |
| `pd-security-auditor` | Доступ только на чтение ко всем ресурсам кластера, события и конфигурацию namespace. Нужен для аудита и расследования инцидентов, без права изменений. | ИБ (`security-auditors`) |
| `pd-cluster-viewer` | Только просмотр ресурсов кластера без доступа к `secrets`: `get`, `list`, `watch`. | Руководители команд, бизнес-аналитики, аудиторы без доступа к секретам (`cluster-viewers`) |
| `pd-namespace-operator` | Управление ресурсами **только в рамках своего namespace**: создание/обновление/удаление deployment, statefulset, daemonset, job, cronjob, service, ingress, configmap, pvc; просмотр pod/log/events. Без доступа к `secrets` и без прав на RBAC. | DevOps и эксплуатация доменов: продажи, ЖКУ, финансы, дата (`sales-operators`, `tenant-operators`, `finance-operators`, `data-operators`) |

## Принцип разграничения по организационной структуре

Организационная структура PropDevelopment отражается в namespace Kubernetes:

- `sales` — сервисы для продаж;
- `tenant` — сервисы ЖКУ и собственников;
- `finance` — финансовые сервисы;
- `data` — хранилище данных, BI и отчётность.

Группы доменных операторов получают права роли `pd-namespace-operator` только в своём namespace.
Права на чтение секретов вынесены в отдельную роль `pd-security-auditor`, чтобы не раздавать их всем администраторам и операторам.
