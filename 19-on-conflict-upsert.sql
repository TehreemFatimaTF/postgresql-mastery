-- Create a users table with a UNIQUE constraint on email.
CREATE TABLE IF NOT EXISTS store.users(
    id INTEGER PRIMARY KEY,
    email TEXT UNIQUE,
    name TEXT
);

-- Insert the first user.
INSERT INTO store.users( id , email, name )
VALUES (1 , 'example@gmail.com', 'naina' );



-- Same table redefined; IF NOT EXISTS means this statement is simply skipped since the table already exists.
CREATE TABLE IF NOT EXISTS store.users(
    id INTEGER PRIMARY KEY,
    email TEXT UNIQUE,
    name TEXT
);

-- ON CONFLICT: if the email already exists, update the name instead of failing (this is an UPSERT).
INSERT INTO store.users( id , email, name )
VALUES (2 , 'example@gmail.com', 'tehreem fatima' )
ON CONFLICT (email)

-- DO UPDATE: on conflict, update the existing row using EXCLUDED (the row that was attempted to insert).
DO UPDATE SET
    name = EXCLUDED.name

RETURNING *;


-- Confirm the final state of the table after the upsert.
SELECT * FROM store.users;