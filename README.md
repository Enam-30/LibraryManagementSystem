# Library Management System

A web-based Library Management System developed using Java Servlet, JSP, JDBC, and MySQL. This application helps manage library books, members, book assignments, and returns through a simple and user-friendly interface.

## Features

- **User Authentication:** Secure login interface for accessing the system.
- **Dashboard:** Overview of library activities and issued books.
- **Book Management:** Add, view, and update book information.
- **User Management:** Register and manage library members.
- **Book Assignment:** Assign available books to registered members.
- **Book Return:** Manage book returns and record book conditions.
- **Due Date Tracking:** Identify active, due-today, and overdue books.
- **Database Integration:** Store and manage library information using MySQL.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend programming |
| Java Servlet | Request and response handling |
| JSP | Dynamic web pages |
| JDBC | Database connectivity |
| MySQL | Relational database |
| Apache Tomcat 9 | Web application server |
| JSTL | JSP tag library |
| HTML, CSS, JavaScript | Frontend development |
| Bootstrap 5 | Responsive UI |

## Project Structure

```text
LibraryManagementSystem/
│
├── database/
│   └── lms.sql
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/lms/
│       │       ├── controller/
│       │       ├── dao/
│       │       ├── daoImpl/
│       │       ├── pojo/
│       │       ├── service/
│       │       ├── serviceImpl/
│       │       └── util/
│       │
│       └── webapp/
│           ├── assets/
│           │   └── css/
│           ├── jsp/
│           │   └── includes/
│           └── WEB-INF/
│               ├── lib/
│               └── web.xml
│
└── README.md
```

## Requirements

Make sure the following software is installed:

- JDK 25 (or a compatible configured JDK)
- MySQL Server 8.0 or later
- Apache Tomcat 9.0
- Eclipse IDE / Spring Tools for Eclipse with Web Tools support

## Database Setup

1. Start MySQL Server.
2. Open MySQL Workbench.
3. Open the `database/lms.sql` file.
4. Execute the SQL script.

This script creates the `library_db` database and the required tables:

- `users`
- `books`
- `book_issued`

It also inserts a sample administrator account.

## Database Configuration

Open:

```text
src/main/java/com/lms/util/DbUtil.java
```

Replace the password placeholder with your local MySQL password. Do not commit real database credentials to GitHub.

## Server Configuration

1. Install Apache Tomcat 9.
2. Add Tomcat 9 to Eclipse or Spring Tools.
3. Import the project as an existing Eclipse project.
4. Configure the project to use the Tomcat 9 runtime.
5. Add `LibraryManagementSystem` to the Tomcat server.
6. Start the server.

Open the application in your browser:

```text
http://localhost:8080/LibraryManagementSystem/
```

## Sample Admin Account

The SQL script provides a sample administrator account:

| Field | Value |
|---|---|
| Email | admin@library.com |
| Password | admin123 |

**Note:** This is a demonstration account. Change the default password and use proper password hashing before deploying the application in a real environment.

## Important Notes

- This project uses the `javax.servlet` API and is intended for Apache Tomcat 9.
- Tomcat 10 or later requires migration from `javax.servlet` to `jakarta.servlet`.
- MySQL must be running before starting the application.
- Update database connection settings according to your local environment.

## License

This project is intended for educational and learning purposes.
