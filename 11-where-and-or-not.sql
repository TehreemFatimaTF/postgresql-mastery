


-- Filter products with a price greater than 100.
 SELECT name , price FROM store.products where price > 100;

-- AND -> all conditions must be true.
-- OR -> at least one condition must be true.
-- NOT -> reverses the condition.

-- AND: both conditions must be true for a row to be returned.
 SELECT name , price FROM store.products where price > 100 AND PRICE < 200 ;

-- OR: a row is returned if either condition is true.
SELECT name FROM store.products WHERE name = 'remote' OR name = 'keyboard' ;

-- NOT: reverses the condition that follows it.
SELECT name, price FROM store.products WHERE NOT price < 100;