# Files

Модуль для работы с файлами через MinIO.

## Загрузить файл

**POST** `/files/upload`

Тело запроса: `multipart/form-data`

| Поле | Тип  | Описание          |
| ---- | ---- | ----------------- |
| file | File | Файл для загрузки |

**Ответ**

```json
{
  "statusCode": 200,
  "body": {
    "fileName": "1773832382463-Снимок экрана 2025-11-17 171950.png"
  }
}
```

## Получить ссылку на файл

**GET** `/files/:fileName`

**Ответ**

```json
{
  "statusCode": 200,
  "body": {
    "url": "http://minio:9000/documents/1773831097192-%D0%A1%D0%BD%D0%B8%D0%BC%D0%BE%D0%BA%20%D1%8D%D0%BA%D1%80%D0%B0%D0%BD%D0%B0%202025-11-17%20171950.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=admin%2F20260318%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20260318T111248Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=f4ba635a7c54dbf2cd20bb07b312349818c1f62d7421f5d978ebe1d1491f11da"
  }
}
```

## Удалить файл

**DELETE** `/files/:fileName`

**Ответ**

```json
{
  "statusCode": 200,
  "body": {
    "message": "Файл 1773831097192-Снимок экрана 2025-11-17 171950.png удалён"
  }
}
```
