# HR Management System

## Инструментарий

| Компонент               | Инструмент                      |
| ----------------------- | ------------------------------- |
| ОС                      | Windows + WSL                   |
| IDE                     | Visual Studio Code              |
| СУБД                    | PostgreSQL (Docker)             |
| Просмотр БД             | Расширение PostgreSQL в VS Code |
| Система контроля версий | Git                             |

### Запуск PostgreSQL в Docker

```bash
docker run --name hr-postgres \
  -e POSTGRES_PASSWORD=secret \
  -e POSTGRES_DB=hr_db \
  -p 5432:5432 \
  -d postgres
```

Подключение из VS Code: хост `localhost`, порт `5432`, пользователь `postgres`, пароль `secret`.

---

## Git — основные команды

### Настройка

```bash
git config --global user.name "Имя Фамилия"
git config --global user.email "email@example.com"
```

### Инициализация и клонирование

```bash
git init                        # создать новый репозиторий
git clone <url>                 # клонировать существующий
```

### Состояние и просмотр

```bash
git status                      # текущее состояние рабочей директории
git log                         # история коммитов
```

### Сохранение изменений

```bash
git add <файл>                  # добавить файл в индекс
git add .                       # добавить все изменения
git commit -m "сообщение"       # зафиксировать изменения
```

### Ветки

```bash
git branch                      # список веток
git branch <имя>                # создать ветку
git checkout <имя>              # переключиться на ветку
git checkout -b <имя>           # создать и переключиться
git merge <имя>                 # слить ветку в текущую
git branch -d <имя>             # удалить ветку
```

### Удалённый репозиторий

```bash
git remote add origin <url>     # добавить удалённый репозиторий
git push origin <ветка>         # отправить изменения
git pull                        # получить и слить изменения
git fetch                       # получить изменения без слияния
```

### Откат изменений

```bash
git restore <файл>              # отменить изменения в файле
git restore --staged <файл>     # убрать файл из индекса
git revert <хэш>                # отменить коммит (создаёт новый коммит)
git reset --hard <хэш>          # откатиться к коммиту (удаляет изменения)
```

### .gitignore

Файл `.gitignore` указывает Git, какие файлы игнорировать:

```
.env
__pycache__/
*.pyc
node_modules/
```
