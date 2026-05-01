# 🎯 ТАЙГА — Охотничий арсенал

Полноценный интернет-магазин охотничьего оружия на **ASP.NET Core 8 + Blazor Server + PostgreSQL**.

---

## 🗂 Структура проекта

```
TaigaArsenal/
├── src/
│   ├── TaigaArsenal.Domain/      # Сущности (Entities)
│   ├── TaigaArsenal.Data/        # DbContext, Repository, DbSeeder
│   ├── TaigaArsenal.Services/    # Бизнес-логика (5 сервисов)
│   └── TaigaArsenal.Web/         # Blazor-компоненты, страницы, CSS, JS
├── Dockerfile
├── docker-compose.yml
└── TaigaArsenal.sln
```

---

## 🚀 Способ 1 — Docker (рекомендуется, одна команда)

### Требования
- Docker Desktop (Windows/Mac/Linux)

### Запуск
```bash
git clone <repo-url>
cd TaigaArsenal
docker-compose up --build
```

Открыть в браузере: **http://localhost:8080**

База данных и файлы сохраняются в Docker-volumes (данные не теряются при перезапуске).

---

## 💻 Способ 2 — dotnet run (без Docker)

### Требования
- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8)
- PostgreSQL 14+ (локально)

### 1. Создать базу данных

```sql
CREATE USER taiga WITH PASSWORD 'taiga_pass';
CREATE DATABASE taiga_db OWNER taiga;
```

Или через pgAdmin / DBeaver.

### 2. Настроить строку подключения

В файле `src/TaigaArsenal.Web/appsettings.json`:
```json
{
  "ConnectionStrings": {
    "Default": "Host=localhost;Port=5432;Database=taiga_db;Username=taiga;Password=taiga_pass"
  }
}
```

### 3. Запустить

```bash
cd src/TaigaArsenal.Web
dotnet run
```

Открыть: **https://localhost:5001** или **http://localhost:5000**

> Миграции и seed-данные применяются автоматически при первом запуске.

---

## 👥 Тестовые аккаунты

| Роль          | Email                   | Пароль          |
|---------------|-------------------------|-----------------|
| Администратор | admin@taiga.ru          | Admin123!       |
| Консультант   | consultant@taiga.ru     | Consultant123!  |
| Поддержка     | support@taiga.ru        | Support123!     |
| Пользователь  | user@taiga.ru           | User123!        |

---

## ✅ Функциональность

### Каталог и покупки
- 7 категорий товаров: гладкоствольное, нарезное, патроны, оптика, снаряжение, расходники, мишени
- Поиск, фильтрация по категории и сортировка
- Карточки товаров с детальной страницей
- Корзина с управлением количеством
- Оформление заказа

### Лицензирование
- Подача заявки на оружие, требующее лицензии
- Загрузка документов (PDF, DOCX, PNG до 10 МБ)
- Модерация администратором (одобрение / отклонение с комментарием)
- Блокировка покупки без одобренной лицензии

### Поддержка
- Создание обращений пользователями
- Диалог (чат) с поддержкой / администратором
- Статусы: Открыто → В обработке → Закрыто
- Панель тикетов для Support и Admin

### Роли
| Роль         | Возможности |
|--------------|-------------|
| Гость        | Каталог, регистрация |
| User         | Каталог, корзина, заказы, лицензии, тикеты |
| Consultant   | Всё выше + управление товарами и категориями |
| Support      | Ответы на тикеты |
| Admin        | Всё: модерация лицензий, управление пользователями, роли |

### Панель управления (Admin / Consultant)
- CRUD товаров и категорий
- Просмотр и изменение статуса заказов
- Модерация лицензионных заявок
- Управление пользователями и ролями

---

## 🛠 Технологии

- **Backend:** ASP.NET Core 8, Entity Framework Core 8 (Code First)
- **Frontend:** Blazor Server (интерактивные компоненты)
- **БД:** PostgreSQL 16
- **Auth:** ASP.NET Identity
- **DI:** встроенный IoC-контейнер
- **Контейнеризация:** Docker, docker-compose
- **Пакеты:** Blazored.Toast, Npgsql.EF

---

## 📁 Архитектура

```
Domain  ←  Data  ←  Services  ←  Web
```

- **Domain** — POCO-сущности, нет зависимостей
- **Data** — DbContext с Fluent API, Repository<T>, DbSeeder
- **Services** — интерфейсы + реализации бизнес-логики
- **Web** — Blazor-компоненты, страницы, DI-регистрация

---

## 📝 Миграции EF Core

```bash
cd src/TaigaArsenal.Web
dotnet ef migrations add InitialCreate --project ../TaigaArsenal.Data
dotnet ef database update
```
