# PostgreSQL Full Course (2026) - Comprehensive Learning Repository

## Overview

This repository contains a comprehensive, hands-on collection of PostgreSQL and SQL practice files designed for a complete beginner-to-advanced **PostgreSQL Full Course**. Each file focuses on a specific database concept and is numbered sequentially in the order concepts are learned. You can read and execute these files top to bottom as a complete, structured course.

## What You Will Learn

- Relational Database Management Systems (RDBMS) & PostgreSQL Fundamentals
- SQL (Structured Query Language) Syntax and Best Practices
- Database and Schema Management
- Table Creation and Column Design
- PostgreSQL Data Types (`INTEGER`, `TEXT`, `NUMERIC`, `BOOLEAN`, `DATE`, `TIMESTAMP`)
- Column Constraints (`NULL`, `DEFAULT`, `IDENTITY`, `NOT NULL`, `UNIQUE`, `CHECK`, `PRIMARY KEY`, `FOREIGN KEY`)
- CRUD Operations (`INSERT`, `SELECT`, `UPDATE`, `DELETE`) with `RETURNING`
- Advanced Filtering & Searching (`WHERE`, `AND`, `OR`, `NOT`, `IN`, `BETWEEN`, `LIKE`, `ILIKE`, `IS NULL`, `ORDER BY`)
- Table Relationships (One-to-One, One-to-Many) & Joins (`INNER JOIN`, `LEFT JOIN`)
- Data Aggregation (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`)
- Subqueries & Advanced Querying
- Handling Conflicts and Upserts (`ON CONFLICT / DO UPDATE`)

## Repository Structure & Course Curriculum

| File | Core Topic Covered | Description |
|---|---|---|
| `01-intro.sql` | Introduction | Databases, relational model, SQL vs PostgreSQL, CRUD operations, and `psql`. |
| `02-create-database.sql` | Database Creation | Creating databases using `CREATE DATABASE`. |
| `03-schema.sql` | Schemas | Organizing database objects with schemas (`CREATE SCHEMA`). |
| `04-tables.sql` | Tables | Creating relational tables (`categories`, `products`). |
| `05-data-types.sql` | Data Types | Working with `INTEGER`, `TEXT`, `NUMERIC`, `BOOLEAN`, `DATE`, and `TIMESTAMP`. |
| `06-null-default.sql` | Defaults & Identity | Handling missing values (`NULL`), default values (`DEFAULT`), and auto-incrementing identity columns. |
| `07-basic-constraint.sql` | Constraints | Enforcing data integrity with `NOT NULL`, `UNIQUE`, and `CHECK`. |
| `08-primary-key.sql` | Primary Keys | Uniquely identifying records with `PRIMARY KEY`. |
| `09-foreign-key.sql` | Foreign Keys | Establishing parent-child relationships between tables using `FOREIGN KEY`. |
| `10-insert-returning.sql` | Inserting Data | Bulk insertion of records and returning modified rows with `RETURNING`. |
| `11-where-and-or-not.sql` | Filtering Data | Using `WHERE`, `AND`, `OR`, and `NOT` for conditional queries. |
| `12-in-between-like-ilike-is-null-orderby.sql` | Advanced Filtering & Sorting | Pattern matching (`LIKE`, `ILIKE`), ranges (`BETWEEN`), lists (`IN`), `IS NULL`, and sorting (`ORDER BY`). |
| `13-update-delete.sql` | Modifying & Removing Data | Updating records (`UPDATE`) and deleting records (`DELETE`) safely with `WHERE` clauses. |
| `14-relationship.sql` | Relational Modeling | Setting up sample relational schemas (`students`, `students_profile`, `course`, `enrollments`). |
| `15-inner-left-join.sql` | Table Joins | Combining data across tables using `INNER JOIN` and `LEFT JOIN`. |
| `16-one-to-one-and-one-to-many.sql` | Relationship Patterns | Practical implementation and querying of One-to-One and One-to-Many relationships. |
| `17-aggregate-groupby-having.sql` | Aggregation & Grouping | Summarizing data with `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, and filtering groups with `HAVING`. |
| `18-subqueries.sql` | Subqueries | Writing nested queries inside `WHERE` clauses for advanced analysis. |
| `19-on-conflict-upsert.sql` | Upserts | Handling duplicate key conflicts gracefully with `ON CONFLICT (email) DO UPDATE`. |

## Recommended Learning Roadmap

1. **Foundations (`01`–`04`)**: Understand relational databases, create your database and schemas, and build basic tables.
2. **Data Integrity (`05`–`09`)**: Master PostgreSQL data types, default values, constraints, primary keys, and foreign keys.
3. **CRUD & Filtering (`10`–`13`)**: Learn how to insert, filter, sort, update, and delete data effectively.
4. **Relational Joins (`14`–`16`)**: Model complex data relationships and join tables to query related information.
5. **Advanced Analytics (`17`–`19`)**: Perform aggregations, write subqueries, and handle upserts like a professional database engineer.

## How to Practice

1. Connect to your PostgreSQL server using `psql`:
   ```bash
   psql -h localhost -U postgres
   ```
2. Run any script file directly in sequence:
   ```bash
   psql -h localhost -U postgres -d postgresql_course -f 01-intro.sql
   ```
3. Execute files in numeric order (`01` through `19`) as subsequent scripts depend on databases, schemas, tables, and data established in earlier steps.
4. Inspect table structures within `psql`:
   ```sql
   \d store.products
   ```
