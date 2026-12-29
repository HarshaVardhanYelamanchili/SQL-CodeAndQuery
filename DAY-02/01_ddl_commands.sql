-- CREATE: Create a new table
CREATE TABLE IF NOT EXISTS courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    duration INTEGER
);

PRAGMA table_info(courses);
