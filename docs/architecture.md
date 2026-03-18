# Архитектура

## Стек

- **Backend**: Node.js 22 / NestJS
- **Frontend**: Vue 3 / Quasar / Vite
- **База данных**: PostgreSQL 17
- **Хранилище файлов**: MinIO
- **Веб-сервер**: Nginx
- **Контейнеризация**: Docker / Docker Compose

## Схема сервисов

| Сервис     | Порт | Описание            |
| ---------- | ---- | ------------------- |
| API        | 3000 | NestJS приложение   |
| App        | 80   | Vue.js приложение   |
| PostgreSQL | 5432 | База данных         |
| MinIO API  | 9000 | Хранилище файлов    |
| MinIO UI   | 9001 | Веб-интерфейс MinIO |
