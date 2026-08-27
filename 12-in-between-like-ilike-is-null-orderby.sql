

-- IN: matches any value from the provided list.
SELECT name , price FROM store.products WHERE name IN ('keyboard', 'remote');

-- BETWEEN: filters values within a range (inclusive).
SELECT name , price FROM store.products WHERE price BETWEEN 100 AND 300;

-- LIKE is used when you need to search text using patterns.

-- LIKE: case-sensitive pattern matching using % as a wildcard for any characters.
SELECT name  FROM store.products WHERE name LIKE '%keyboard%';

-- The underscore (_) matches exactly one character.
-- '_ouse' -> can match: house, mouse
-- LIKE is case-sensitive.

-- LIKE with _: matches any single character.
SELECT name  FROM store.products WHERE name LIKE '%_eyboard%';

-- ILIKE
-- Ignores uppercase and lowercase differences.
-- Matches Mouse, MOUSE, mouse the same way.

-- ILIKE: same as LIKE but case-insensitive.
SELECT name  FROM store.products WHERE name ILIKE '%KEYBOARD';

-- IS NULL is used to find rows with a NULL (missing) value.

-- IS NULL: finds rows where category_id has no value.
SELECT name , category_id FROM store.products WHERE category_id IS NULL;

-- IS NOT NULL is used to find rows where the value is not NULL.

-- IS NOT NULL: finds rows where category_id does have a value.
SELECT name , category_id FROM store.products WHERE category_id IS NOT NULL;

-- ORDER BY with DESC: sorts results from highest price to lowest.
SELECT name, price FROM store.products ORDER BY price DESC;
-- ORDER BY with ASC: sorts results from lowest price to highest.
SELECT name, price FROM store.products ORDER BY price ASC;
-- ORDER BY on a text column: sorts names alphabetically.
SELECT name, price FROM store.products ORDER BY name ASC;
