CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT,
    age INTEGER,
    department TEXT,
    cgpa REAL
);

INSERT INTO students VALUES
(1, 'Harsha', 22, 'ECE', 8.5),
(2, 'Rahul', 21, 'CSE', 9.2),
(3, 'Priya', 22, 'EEE', 8.8);

SELECT * FROM students;