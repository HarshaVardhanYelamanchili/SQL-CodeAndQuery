-- Identify tables and columns

SELECT name FROM sqlite_master
WHERE type = 'table';

PRAGMA table_info(students);