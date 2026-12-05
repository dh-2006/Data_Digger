# Data Digger

## E-Commerce Store Database Project

### Project Overview
Data Digger is a practical SQL project developed using MySQL. The project demonstrates how to create and manage an E-Commerce Store database using SQL queries.

It covers:
- Creating a database and tables
- Inserting sample records
- Retrieving, updating, and deleting records
- Using primary keys and foreign keys
- Filtering and sorting data
- Using aggregate functions such as `SUM()`, `COUNT()`, `MAX()`, `MIN()`, and `AVG()`
- Joining tables and grouping records

## Tables Used

| Table Name | Description |
|---|---|
| `Customers` | Stores customer details such as name, email, and address |
| `Orders` | Stores order details, customer ID, order date, and total amount |
| `Products` | Stores product name, price, and stock |
| `OrderDetails` | Stores products and quantities included in each order |

## SQL Concepts Covered

- `CREATE DATABASE` and `CREATE TABLE`
- `INSERT INTO`
- `SELECT`
- `UPDATE`
- `DELETE`
- `WHERE`
- `ORDER BY`
- `BETWEEN`
- `PRIMARY KEY`
- `FOREIGN KEY`
- `JOIN`
- `GROUP BY`
- `LIMIT`
- `SUM()`, `COUNT()`, `MAX()`, `MIN()`, and `AVG()`

## Project Files

- `DataDigger.sql` – Complete SQL source code for creating tables, inserting sample data, and performing the required queries.
- `README.md` – Project information and instructions.

## How to Run the Project

1. Install and open MySQL or XAMPP.
2. Open phpMyAdmin or a MySQL query editor.
3. Open the `DataDigger.sql` file.
4. Execute the SQL script.
5. Use `SHOW TABLES;` to check the created tables.
6. Use `SELECT * FROM table_name;` to view the records in each table.

> Note: Run the SQL script on a fresh database. The `DELETE` statements near the end of the script remove sample records, so review or comment them out if you want to keep all sample data.

## Project Links

Click the links below to open the project video or source code.

- ▶️ [![Watch Project Video](https://img.shields.io/badge/▶️_Watch_Project_Demo-blue?style=for-the-badge)](https://drive.google.com/file/d/12wYDmWXA-IaEQSniPXqjWL-UhmeKYkon/view?usp=sharing)
- 💻 [![Open Source Code](https://img.shields.io/badge/💻_View_Source_Code-green?style=for-the-badge)](https://github.com/dh-2006/Data_Digger/blob/main/Data_Digger.sql)

> Important: Replace the two placeholder link addresses above with your actual video URL and GitHub repository URL. After replacing them, the links will open when clicked.

## Assumptions

- Sample customer, order, and product records are used for demonstration.
- `CustomerID`, `OrderID`, `ProductID`, and `OrderDetailID` are used as primary keys in their respective tables.
- Foreign keys connect the related tables.
- The sample dates use `CURDATE()` and `DATE_SUB()` so that the recent-orders query works relative to the date when the script is executed.

## Author

**Student Project –  Data Digger**

