# SpendSmart – Smart Expense and Budget Manager

A full-stack personal finance app built using **Spring Boot 3 + Spring Security + Spring Data JPA + MySQL** on the back end and **HTML / CSS / JavaScript / Bootstrap 5 / Chart.js** on the front end.

All application data is stored in MySQL, and every user's records are isolated from other users.

## Features

**Core (from the project brief)**
- Registration, login, logout (BCrypt passwords, session-based Spring Security)
- Dashboard: income, expenses, balance, budget, savings, recent transactions, charts
- Expense and income management with search and filters by text, category and date
- Overall and category-wise monthly budgets with colour-coded progress bars
- Smart overspending alerts at 80%, 100% and when exceeded (overall and per category)
- Analytics: pie, bar and line charts, monthly and yearly reports, category analysis
- Savings goals with progress rings, profile and password management

**Advanced additions**

| Feature | Where |
|---|---|
| Recurring transactions that post automatically (daily / weekly / monthly / yearly) | `RecurringService`, Recurring page |
| Financial health score (0-100) | `FinanceMath.healthScore`, Dashboard |
| Smart insights: biggest category, month-over-month change, month-end forecast, safe daily spend | `DashboardController` |
| Notification centre with unread badge, mark all read, clear | Bell icon in top bar |
| Savings goal contributions, withdrawals and "save X per month" suggestion | Savings page |
| One-click "copy last month's budgets" | Budgets page |
| CSV export of filtered transactions (formula-injection safe) | `ExportController` |
| Dark mode, printable reports, multi-currency display | Top bar, Analytics, Profile |
| Demo data seeder (4 months of data) | `DataSeeder` |

## Folder structure

```text
spendsmart/
├── pom.xml
├── README.md
├── database/
│   ├── schema.sql
│   └── sample_data.sql
├── docs/VIVA_AND_DEMO.md
├── .devcontainer/
│   ├── devcontainer.json
│   ├── setup-mysql.sh
│   └── start-mysql.sh
├── .vscode/
└── src/
    ├── main/
    │   ├── java/com/spendsmart/
    │   │   ├── SpendSmartApplication.java
    │   │   ├── config/
    │   │   ├── security/
    │   │   ├── entity/
    │   │   ├── repository/
    │   │   ├── service/
    │   │   ├── controller/
    │   │   └── util/
    │   └── resources/
    │       ├── application.properties
    │       └── static/
    └── test/java/com/spendsmart/FinanceMathTest.java
```

## Run in GitHub Codespaces (Recommended)

SpendSmart includes a Dev Container configuration that automatically prepares the development environment.

### Automatic environment setup

When a new Codespace is created, the configuration is designed to:

- Install Java 17.
- Install Apache Maven.
- Install MySQL Server.
- Start MySQL automatically.
- Create the `spendsmart` database.
- Create the `spendsmart_user` database account and grant database permissions.

No manual MySQL installation or database creation is required in Codespaces.

### Steps to run

1. Open this GitHub repository.
2. Click the green **Code** button.
3. Select the **Codespaces** tab.
4. Click **Create codespace on main**.
5. Wait for the Dev Container setup to finish.
6. Open the integrated terminal.
7. Navigate to the project directory if necessary:

```bash
cd /workspaces/spendsmart
```

8. Start the application:

```bash
mvn spring-boot:run
```

9. Wait for Spring Boot to finish starting.
10. Open the **Ports** tab in Codespaces.
11. Find port `8080` and open its forwarded address.

SpendSmart should now be accessible in your browser.

### Optional build and test

To compile, run tests and package the application before starting it, execute:

```bash
mvn clean package
```

Then start the application:

```bash
mvn spring-boot:run
```

### Demo login

- **Email:** demo@spendsmart.com
- **Password:** Demo@123

You can also register a new account.

**Important:** Each Codespace has its own MySQL database. Data created in one Codespace is not automatically shared with another Codespace.

## Run locally in VS Code

### Prerequisites

- JDK 17 or later
- Apache Maven 3.9+
- MySQL 8 or compatible version
- Visual Studio Code

### Setup

1. Install the recommended VS Code extensions:
   - Extension Pack for Java
   - Spring Boot Extension Pack
   - Lombok Annotations Support

2. Start your local MySQL server.

3. Create the database:

```sql
CREATE DATABASE spendsmart;
```

4. Create a MySQL application user and grant permissions:

```sql
CREATE USER 'spendsmart_user'@'localhost' IDENTIFIED BY 'YOUR_PASSWORD';

GRANT ALL PRIVILEGES ON spendsmart.* TO 'spendsmart_user'@'localhost';

FLUSH PRIVILEGES;
```

5. Configure the database credentials using environment variables:

```bash
export DB_USERNAME=spendsmart_user
export DB_PASSWORD=YOUR_PASSWORD
```

6. Open the project folder in VS Code.

7. Run the application:

```bash
mvn spring-boot:run
```

8. Open:

```text
http://localhost:8080
```

**IntelliJ / Eclipse:** Import the project as an existing Maven project, enable Lombok annotation processing and run `SpendSmartApplication`.

The first application start creates the required tables through Hibernate and loads demo data. Set `spendsmart.seed-demo=false` to skip demo data.

> The pages load Bootstrap, Bootstrap Icons, Chart.js and the Manrope font from a CDN, so an internet connection is needed in the browser.

## REST API

All `/api/**` endpoints require a logged-in session except registration and login.

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/api/auth/register` | Create account |
| POST | `/api/auth/login` | Log in (starts session) |
| POST | `/api/auth/logout` | Log out |
| GET | `/api/auth/me` | Current user |
| GET / PUT | `/api/profile` | View / update profile |
| PUT | `/api/profile/password` | Change password |
| GET | `/api/dashboard?year=&month=` | Cards, insights, health score, recent items |
| GET, POST | `/api/expenses` (`?q=&category=&from=&to=`) | List with filters / add |
| PUT, DELETE | `/api/expenses/{id}` | Edit / delete |
| GET, POST | `/api/income` | List with filters / add |
| PUT, DELETE | `/api/income/{id}` | Edit / delete |
| GET | `/api/budgets?month=&year=` | Budgets with spent, remaining, percent |
| POST | `/api/budgets` | Create or update a budget |
| POST | `/api/budgets/copy-previous?month=&year=` | Copy last month's budgets |
| DELETE | `/api/budgets/{id}` | Remove budget |
| GET, POST | `/api/savings` | Goals / create goal |
| PUT, DELETE | `/api/savings/{id}` | Edit / delete goal |
| POST | `/api/savings/{id}/contribute` | Add (positive) or withdraw (negative) money |
| GET | `/api/analytics/report?year=&month=` | Totals and category breakdown (`month=0` for the year) |
| GET | `/api/analytics/monthly?year=` | 12-month income and expense arrays |
| GET | `/api/analytics/trend?year=&month=` | Daily or monthly spending trend |
| GET, POST | `/api/recurring` | List / create recurring rule |
| PUT, DELETE | `/api/recurring/{id}` | Edit / delete rule |
| POST | `/api/recurring/run-now` | Post all due items immediately |
| GET | `/api/notifications` | Latest alerts and unread count |
| PUT | `/api/notifications/read-all` | Mark all read |
| DELETE | `/api/notifications` | Clear all |
| GET | `/api/export/transactions.csv?type=expense\|income` | Download CSV |

## Testing

### Automated testing

Run:

```bash
mvn test
```

This runs `FinanceMathTest`, covering percentage calculations, alert thresholds and financial health score calculations.

### Manual test cases

| # | Steps | Expected |
|---|---|---|
| 1 | Register with an existing email | Error: email already registered |
| 2 | Register with password `abc` | Validation error (8+ characters, letters and numbers) |
| 3 | Log in with a wrong password | "Incorrect email or password" |
| 4 | Open `/dashboard.html` while logged out | Redirected to login |
| 5 | Add an expense with amount `-50` or `0` | Rejected, nothing saved |
| 6 | Add, edit, delete an expense | List and dashboard totals update |
| 7 | Set Food budget 1000, add Food expenses of 800, then 200, then 50 | Alerts at 80%, 100% and "exceeded" appear once each |
| 8 | Filter expenses by category and date range | Only matching rows; total changes |
| 9 | Export CSV | File downloads, opens in Excel |
| 10 | Add a recurring expense with a past date, click "Post due items now" | Transactions created, next date moves forward |
| 11 | Log in as a second user | Cannot see the first user's data; `/api/expenses/{other id}` returns 404 |
| 12 | Add 500 to a goal, withdraw more than saved | Error on over-withdraw |

### Quick API check (curl)

```bash
curl -c jar.txt -H "Content-Type: application/json" -d '{"email":"demo@spendsmart.com","password":"Demo@123"}' http://localhost:8080/api/auth/login

curl -b jar.txt "http://localhost:8080/api/dashboard?year=2026&month=11"
```

## Security notes

- Passwords are hashed using BCrypt.
- Sessions are managed server-side.
- Every query filters by the logged-in user's ID, preventing users from accessing another user's records.
- Input is validated on the client and again on the server using Bean Validation.
- CSRF protection is disabled to keep the REST + `fetch` demonstration simple. For production, enable CSRF protection and send the token with each request.
- Use HTTPS when deploying publicly.
- Never commit production database credentials or passwords to the public repository.
- The default Codespaces database configuration is intended for development, not production.

## Troubleshooting

| Problem | Fix |
|---|---|
| `Access denied for user` | Check database username and password environment variables |
| `Communications link failure` | Check whether MySQL is running and listening on port 3306 |
| `Unknown database 'spendsmart'` | Check whether the database setup script completed successfully |
| `mysqld is alive` does not appear | Check the MySQL startup script and Codespace creation logs |
| `Port 8080 in use` | Stop the existing application or change `server.port` |
| Red errors about `getX()` / `setX()` in VS Code | Install Lombok Annotations Support, then run Java: Clean Java Language Server Workspace |
| Charts or icons missing | Check your internet connection because these resources load from CDNs |

## Ideas for further work

- Receipt upload with OCR
- Email or SMS alerts
- Bank statement CSV import
- AI assistant that answers questions about spending
- JWT authentication for a mobile app
- Shared household budgets
- PDF report export