-- One-to-one: one row in the first table connects to exactly one row in the second table.

-- One-to-one: each student connects to at most one row in students_profile.
SELECT
    students.name,
    students_profile.city
FROM store.students
LEFT JOIN store.students_profile
   ON students.id = students_profile.student_id;

-- One-to-many
-- One-to-many: one course can have many enrollments.
SELECT
       course.course_name,
       enrollments.student_id
FROM store.course
INNER JOIN store.enrollments
ON course.id = enrollments.course_id;