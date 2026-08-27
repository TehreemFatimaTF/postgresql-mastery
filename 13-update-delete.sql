

-- UPDATE: change the price of the row where name = 'Mouse', and return the updated row.
-- Note: always include a WHERE clause with UPDATE, otherwise every row in the table is changed.
UPDATE store.products SET price = 499.00 WHERE name = 'Mouse' RETURNING id, name , price;

-- DELETE: remove the row where name = 'charger', and return the deleted row.
-- Note: always include a WHERE clause with DELETE, otherwise every row in the table is removed.
DELETE FROM store.products WHERE name = 'charger' RETURNING name , id , price ;