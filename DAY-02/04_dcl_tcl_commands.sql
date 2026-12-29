-- Enable read-only mode for the connection
PRAGMA query_only = ON;

-- Retrieve information
SELECT * FROM courses;

-- Disable read-only mode
PRAGMA query_only = OFF;

-- Begin a transaction
BEGIN TRANSACTION;

-- Temporarily update a record
UPDATE courses
SET duration = 60
WHERE course_id = 101;

-- Display the modified record
SELECT * FROM courses;

-- Undo the uncommitted change
ROLLBACK;

-- Display the restored records
SELECT * FROM courses;