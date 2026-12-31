CREATE TABLE IF NOT EXISTS students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    age INTEGER CHECK (age >= 18),
    department TEXT NOT NULL,
    email TEXT UNIQUE
);

PRAGMA table_info(students);