


-- Example of INSERT ... RETURNING (kept here as reference, currently commented out).
-- INSERT INTO store.products (id,category_id,name,price)
--VALUES (5,NULL , 'remote ', 89.00)
--RETURNING *



-- Insert multiple rows into store.products in a single INSERT statement.
INSERT INTO store.products (id,category_id,name,price)
VALUES
        (1,1 , 'remote', 89.00),
        (2,NULL , 'keyboard', 54.00),
        (3,2 , 'battery', 2987.00),
        (4,NULL , 'charger', 123.00),
        (5,NULL , 'Mouse', 150.00);

--RETURNING name , id

-- Confirm the inserted rows by selecting them back.
--SELECT * FROM store.products;
SELECT name , price FROM store.products;