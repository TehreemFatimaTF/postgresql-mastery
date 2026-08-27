-- COUNT, SUM, AVG, MIN, and MAX

-- COUNT: returns the total number of rows.
 SELECT COUNT(*) AS students_count_only  FROM store.students;

-- SUM: adds up all values in a numeric column.
SELECT SUM(score) AS total_score_value From store.enrollments;

-- AVG: returns the average value of a numeric column.
SELECT AVG(score) AS total_avg_score From store.enrollments;

-- MIN and MAX: return the smallest and largest values in a column.
SELECT
    MIN(age) AS lowest_age,
    MAX(age) AS highest_age
FROM store.students;

-- Combine several aggregate functions in a single query.
SELECT
    COUNT(*) AS total_student,
    SUM(score) AS total_score,
    AVG(score) AS  avg_score,
    MIN(score) AS lowest_score,
    MAX(score) AS highest_score
FROM store.enrollments;

-- GROUP BY groups rows together based on a common value.

-- GROUP BY: count enrollments per course.
SELECT
       course_id,
       COUNT(*) AS total_student
FROM store.enrollments
GROUP BY course_id;


-- Example result:
-- course_id total_students
-- 1 3
-- 2 2
-- 3 2


-- HAVING is used to filter groups.
-- GROUP BY is used to create the groups.
-- HAVING filters groups AFTER GROUP BY runs, while WHERE filters rows BEFORE grouping.
-- Aggregate conditions (like COUNT(*) > 2) must use HAVING because WHERE cannot see aggregate results.

-- GROUP BY: same grouping shown again as a base for adding a HAVING clause.
SELECT
       course_id,
       COUNT(*) AS total_student
FROM store.enrollments
GROUP BY course_id;