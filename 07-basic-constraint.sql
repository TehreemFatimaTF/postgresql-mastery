-- NOT NULL -> The column must always have a value and cannot be left empty.
-- UNIQUE -> Duplicate values are not allowed in this column.
-- CHECK -> Any value inserted into this column must satisfy the specified condition.

-- Create a table demonstrating NOT NULL, UNIQUE, and CHECK constraints.
CREATE TABLE IF NOT EXISTS store.product_validation_example (
    product_name TEXT NOT NULL,
    sku TEXT UNIQUE,
    price NUMERIC CHECK (price >= 0)
);

-- Run this command to create the table: psql -h localhost -U postgres -d postgresql_course -f 07-basic-constraint.sql
-- Run this command to connect to the database: psql -h localhost -U postgres -d postgresql_course
-- Then run this command to view the table structure: \d store.product_validation_example
