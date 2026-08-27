

-- INNER JOIN - combine data from two tables.
-- it will return rows where a matching value exists in both tables.

-- INNER JOIN: only returns students that have a matching profile row.
SELECT
    students.name,
    students_profile.city
FROM store.students
INNER JOIN store.students_profile
ON students.id = students_profile.student_id;


-- Example data for reference:
-- students
-- id name
-- 1 tehreem
-- 2 ayesha

-- students_profile
-- student_id city
-- 1 karachi
-- 2 lahore


-- LEFT JOIN returns all rows from the left table, even without a match on the right.
SELECT
    students.name,
    students_profile.city
FROM store.students
LEFT JOIN store.students_profile
   ON students.id = students_profile.student_id;