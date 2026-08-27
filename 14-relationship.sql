-- ONE-TO-ONE RELATIONSHIP
-- ONE-TO-MANY
-- INNER JOIN / LEFT JOIN
-- Aggregate functions
-- GROUP BY
-- HAVING
-- Subqueries
-- Transactions
-- ON CONFLICT / UPSERT


-- Create a students table (this will act as the "one" side of relationships).
CREATE TABLE store.students(
    id INTEGER PRIMARY KEY,
    name TEXT ,
    age INTEGER
);

INSERT INTO store.students
VALUES
       (1 , 'tehreem' , 19),
       (2 , 'ayesha' , 17),
       (3 , 'musab' , 23),
       (4 , 'muskan' , 25);

-- Create a one-to-one style table: each student has at most one profile row.
CREATE TABLE store.students_profile(
    student_id INTEGER PRIMARY KEY REFERENCES store.students(id),
    city TEXT

);

INSERT INTO store.students_profile
VALUES
      (1 , 'karachi'),
      (2 , 'Lahore'),
      (3 , 'Islamabad');

-- Create a courses table (this will act as the "one" side of a one-to-many relationship).
CREATE TABLE store.course(
    id INTEGER PRIMARY KEY,
    course_name TEXT ,
    fee INTEGER
);

INSERT INTO store.course
VALUES
      (1 , 'PostgreSql', 3000 ),
      (2 , 'Next.js', 3500),
      (3 , 'React', 4000),
      (4 , 'Node.js', 3200);

-- Create an enrollments table linking students to courses (one-to-many on both sides).
CREATE TABLE store.enrollments(
    student_id INTEGER REFERENCES store.students(id),
    course_id INTEGER REFERENCES store.course(id),
    score INTEGER
);

INSERT INTO store.enrollments
VALUES
      (1 , 1, 30 ),
      (1 , 4, 38 ),
      (2 , 2, 10 ),
      (2 , 3, 87 ),
      (3 , 1, 94 ),
      (3 , 2, 65 ),
      (4 , 3, 90 ),
      (4 , 4, 12 );