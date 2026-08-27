--

-- Create a table to store product categories.
CREATE TABLE IF NOT EXISTS store.categories (
    id INTEGER,
    name  TEXT
);

-- Create a table to store products; category_id will later link to store.categories.
CREATE TABLE IF NOT EXISTS store.products (
    id INTEGER,
    category_id INTEGER,
    name TEXT,
    price NUMERIC
);