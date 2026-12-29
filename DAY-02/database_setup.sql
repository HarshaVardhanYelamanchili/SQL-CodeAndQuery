-- Create students table

CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    department TEXT
);

-- Insert sample student records

INSERT OR IGNORE INTO students
    (id, name, age, department)
VALUES
    (1, 'Harsha', 22, 'ECE'),
    (2, 'Rahul', 21, 'CSE'),
    (3, 'Priya', 22, 'EEE'),
    (4, 'Arjun', 23, 'MECH'),
    (5, 'Sneha', 21, 'ECE');

-- Verify the inserted records

SELECT * FROM students;