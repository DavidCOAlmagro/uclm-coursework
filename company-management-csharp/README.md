# Company payroll app (C# and MySQL)

Databases · UCLM · 2025/2026

**Authors:** David Calzado Olmo, Ignacio Romero Torres, Álvaro Fernández Mora

![Report of expenses by country and month](../docs/payroll-report.png)

*Report by country using sample data. For this screenshot, the same queries ran on SQLite instead of MySQL.*

## What it does

A Windows Forms desktop app to manage the staff and payroll of a company with offices in several countries, backed by a MySQL database.

- **CRUD screens** for countries, offices, employees and positions (an employee's job at an office, with salary and start/end dates)
- **Monthly payments:** generates each employee's gross and net pay for a given month, applying the country's tax rate and the bonus each office pays for every three years worked
- **Reports:** all payments by office, employees by location, expenses by country and month, expenses by office and month, and payments by employee

My part included some of the data model, the employee screen, the layout of the positions screen and three of the reports.

## Data model

```mermaid
erDiagram
  countries ||--o{ offices : "has"
  countries ||--o{ employees : "country of"
  employees ||--o{ positions : "works in"
  offices ||--o{ positions : "offers"
  employees ||--o{ monthlypayments : "is paid"
```

The code has three layers: `domain/` (classes and database access), `persistence/` (the MySQL connection) and `presentation/` (the Windows Forms screens).

## Run it

You need .NET 10 on Windows and a MySQL server.

1. Create the database with [`schema.sql`](schema.sql):

   ```
   mysql -u YOUR_USER -p < schema.sql
   ```

2. Set the connection. Without it, the app connects to `localhost` as `root` with an empty password.

   ```
   set COMPANY_DB_CONNECTION=server=localhost;database=Company;uid=YOUR_USER;pwd=YOUR_PASSWORD;CharSet=utf8;
   ```

3. Run the app from the same terminal:

   ```
   dotnet run --project COMPANY/COMPANY
   ```

Tax rates are stored as fractions, so 21 % is `0.21`.

## Known limitations

SQL queries are built by joining strings instead of using parameters, so the app is open to SQL injection.
