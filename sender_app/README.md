# sender_app (Mock MVP)

Сгенерированная демо-версия Flutter-приложения с mock-данными.

## Вариант 1 — Debug preview (Flutter web-server)

Из корня репозитория:

```bash
./scripts/run_sender_app_preview.sh 7357
```

Проверка доступности:

```bash
./scripts/check_port.sh 7357
```

Открыть в браузере:
- `http://127.0.0.1:7357` (если браузер в том же контейнере)
- если браузер на вашем ПК, откройте **Ports** и опубликуйте порт `7357`.

## Вариант 2 — Static preview (как мини-деплой)

```bash
./scripts/run_sender_app_static_preview.sh 8088
```

Проверка доступности:

```bash
./scripts/check_port.sh 8088
```

Открыть в браузере:
- `http://127.0.0.1:8088` (только внутри контейнера/VM)
- если браузер на вашем ПК, откройте вкладку **Ports** и опубликуйте порт `8088`.

> Важный момент: ошибка `ERR_CONNECTION_REFUSED` на `localhost:8088` на вашем ПК обычно означает, что порт контейнера не проброшен в хост.

## Если нужен новый репозиторий + PR

1. Создайте пустой репозиторий на GitHub/GitLab.
2. Привяжите remote:
   ```bash
   git remote add origin <YOUR_REPO_URL>
   ```
3. Запушьте текущую ветку (если нужен PAT, передайте его через `GITHUB_TOKEN`):
   ```bash
   GITHUB_TOKEN=<YOUR_PAT> ./scripts/migrate_to_new_repo.sh <YOUR_REPO_URL> origin
   ```
4. Откройте PR из `work` в `main` на сайте хостинга.

## Что уже улучшено относительно исходного шаблона
- Исправлен генератор: есть `import os`, файлы создаются в корневой папке `sender_app`.
- Добавлена валидация цены при создании заказа (`int.tryParse` + snackbar).
- Контроллеры вынесены в state и корректно освобождаются через `dispose()`.
- Детали заказа типизированы через `Order`, без `dynamic`.

## Архив проекта (zip)

Из корня репозитория:

```bash
./scripts/package_sender_app.sh
```

По умолчанию архив появится в `dist/sender_app_project.zip`.

Можно указать свои путь и имя:

```bash
./scripts/package_sender_app.sh dist sender_app_demo.zip
```
