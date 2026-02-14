# Перенос этого проекта в новый репозиторий

Используйте скрипт из корня проекта:

```bash
./scripts/migrate_to_new_repo.sh <NEW_REPO_URL> [REMOTE_NAME]
```

Пример:

```bash
./scripts/migrate_to_new_repo.sh git@github.com:you/new-repo.git origin
```

Что делает скрипт:
1. Проверяет, что вы в git-репозитории.
2. Проверяет, что рабочее дерево чистое.
3. Добавляет или обновляет remote.
4. Пушит текущую ветку (`work`) и делает `-u` tracking.

После выполнения:
- откройте новый репозиторий на GitHub/GitLab;
- создайте PR из `work` в `main`.
