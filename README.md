# Marketplace

Практическая работа №4. Маркетплейс: база данных MS SQL Server, API на ASP.NET Core и клиент на WPF.

## Состав

- `db/schema.sql` – создание базы MarketplaceDB и тестовые данные
- `Marketplace.API` – Web API: EF Core, JWT, Swagger
- `Marketplace.WPF` – клиентское приложение
- `Marketplace.Shared` – общие DTO для API и клиента
- `tests/api-tests.ps1` – проверка API

## Запуск

Нужны Visual Studio 2022 с .NET 9 SDK и SQL Server LocalDB.

1. Выполнить `db/schema.sql` в SSMS на сервере `(localdb)\MSSQLLocalDB`. Строка подключения лежит в `Marketplace.API/appsettings.json`.
2. Запустить `Marketplace.API`. API работает на http://localhost:5000, Swagger открывается по адресу http://localhost:5000/swagger.
3. Запустить `Marketplace.WPF`.

Проверка API при запущенном сервере:

```
pwsh tests/api-tests.ps1
```

## Тестовые пользователи

| Логин | Пароль | Роль |
|---|---|---|
| admin | Admin123 | Администратор |
| user | User123 | Пользователь |
