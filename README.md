# SQL Database Testing

A practical QA project demonstrating database testing using PostgreSQL and SQL.

## Project Overview

This project demonstrates how SQL can be used to validate application data, database relationships, calculations, and integrity constraints.

The database contains customers and orders, representing a simple e-commerce-style data model.

## Tools & Technologies

- PostgreSQL
- SQL
- pgAdmin 4
- Visual Studio Code
- Git & GitHub

## Database Structure

### Customers

| Column | Type | Constraint |
|---|---|---|
| id | INTEGER | Primary Key |
| name | VARCHAR(100) | NOT NULL |
| email | VARCHAR(150) | NOT NULL |
| country | VARCHAR(50) | NOT NULL |
| status | VARCHAR(20) | NOT NULL |

### Orders

| Column | Type | Constraint |
|---|---|---|
| id | INTEGER | Primary Key |
| customer_id | INTEGER | Foreign Key |
| product | VARCHAR(100) | NOT NULL |
| quantity | INTEGER | NOT NULL |
| unit_price | NUMERIC | NOT NULL |
| amount | NUMERIC | NOT NULL |
| total_amount | NUMERIC | NOT NULL |

## QA Tests Performed

### Data Validation

- Customer record validation
- Duplicate email detection
- Missing email detection
- Customers without orders
- Orphan order detection
- Invalid quantity and price detection
- Order total validation
- Record count verification

### Database Integrity

- NOT NULL constraint validation
- Foreign key constraint validation
- Verification that rejected records are not inserted

### Defect Detection

An incorrect order total was intentionally introduced and detected using a SQL validation query. The data was then corrected and regression-tested.

## Project Structure

```text
sql-database-testing/
├── database/
│   ├── schema.sql
│   └── test_data.sql
├── tests/
│   ├── customer_data_tests.sql
│   ├── order_data_tests.sql
│   └── integrity_tests.sql
├── test-cases/
│   └── database-test-cases.md
└── README.md