-- A subquery is a query written inside another query.

-- Find the average age of all students.
 SELECT AVG(age) AS total_avg_age FROM store.students;

-- Subquery: the inner query calculates the average age,
-- and the outer query returns students older than that average.
SELECT name, age
FROM store.students
WHERE age > (
    SELECT AVG(age)
    FROM store.students
);
