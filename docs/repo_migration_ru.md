# Перенос этого проекта в новый репозиторий

Используйте скрипт из корня проекта:

```bash
./scripts/migrate_to_new_repo.sh <NEW_REPO_URL> [REMOTE_NAME]
```

Пример:

```bash
./scripts/migrate_to_new_repo.sh https://github.com/you/new-repo.git origin
```

Если репозиторий приватный/нужна авторизация через PAT, используйте переменную окружения `GITHUB_TOKEN`:

```bash
GITHUB_TOKEN=<YOUR_PAT> ./scripts/migrate_to_new_repo.sh https://github.com/you/new-repo.git origin
```

> Скрипт использует токен только для `git push` и не сохраняет токен в `git remote -v`.

Что делает скрипт:
1. Проверяет, что вы в git-репозитории.
2. Проверяет, что рабочее дерево чистое.
3. Добавляет или обновляет remote.
4. Пушит текущую ветку и делает `-u` tracking.
5. При ошибке push печатает подсказку по правам fine-grained PAT.

После выполнения:
- откройте новый репозиторий на GitHub/GitLab;
- создайте PR из текущей ветки в `main`.
