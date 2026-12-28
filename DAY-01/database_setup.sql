-- Create the students table

CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    marks REAL
);

-- Insert sample records

INSERT OR IGNORE INTO students
VALUES
    (1, 'Harsha', 22, 85),
    (2, 'Arjun', 21, 92),
    (3, 'Ravi', 22, 78),
    (4, 'Priya', 20, 95),
    (5, 'Sneha', 21, 88);




/* 
    CREATE TABLE	--- Creates a new table inside the database.
    IF NOT EXISTS   --- Creates the table only if it doesn't already exist.
    students	    --- Name of the table.
    (	            --- Beginning of the table structure.
    id	            --- Name of the first column.
    INTEGER     	--- Stores whole numbers.
    PRIMARY KEY 	--- Uniquely identifies each student record.
    name TEXT	    --- Stores the student's name as text.
    age INTEGER 	--- Stores the student's age as a whole number.
    marks REAL	    --- Stores marks, including decimal values.
    )	            --- End of the table structure.
    INSERT	        --- Inserts new records.
    OR IGNORE	    --- Skips records that violate applicable constraints, such as duplicate primary keys.
    INTO students	--- Specifies the destination table.
    VALUES		    --- Specifies the data to insert.
    ;		        --- Indicates the end of an SQL statement.
*/