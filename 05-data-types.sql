-- Data types specify the kind of data a column can store in PostgreSQL.

-- INTEGER : Stores whole numbers (e.g., 10, 98, 2475).
-- TEXT : Stores character strings / text data (e.g., product names, descriptions).
-- NUMERIC : Stores precise decimal numbers (e.g., 998.30, 78.02).
-- BOOLEAN : Stores truth values (TRUE or FALSE).
-- DATE : Stores calendar dates (e.g., 2026-08-07).
-- TIMESTAMP : Stores both date and time (e.g., 2026-08-21 10:30:00).

-- Create a table demonstrating common PostgreSQL data types.
CREATE TABLE IF NOT EXISTS store.product_details (
    id INTEGER,
    name TEXT,
    price NUMERIC(10,2),
    is_active BOOLEAN,
    stock INTEGER,
    launch_date DATE,
    created_at TIMESTAMP
);
