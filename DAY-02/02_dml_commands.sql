-- INSERT: Add new records
INSERT INTO courses VALUES
(101, 'Python', 30),
(102, 'SQL', 30),
(103, 'Java', 45);

-- UPDATE: Modify an existing record
UPDATE courses
SET duration = 40
WHERE course_id = 101;

-- DELETE: Remove an existing record
DELETE FROM courses
WHERE course_id = 103;

-- Display the final records
SELECT * FROM courses;