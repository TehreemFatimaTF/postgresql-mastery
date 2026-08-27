-- A schema is a named area that lives inside a database.
-- A schema is required to organize tables.
-- A single database can contain multiple schemas.

-- Create the 'store' schema if it does not already exist.
CREATE SCHEMA IF NOT EXISTS store;

-- Check whether the 'store' schema was created successfully.
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'store';
