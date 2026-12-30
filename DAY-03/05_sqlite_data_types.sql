CREATE TABLE datatype_demo (
    integer_value INTEGER,
    real_value REAL,
    text_value TEXT,
    blob_value BLOB
);

INSERT INTO datatype_demo VALUES
(100, 25.75, 'Hello SQLite', X'48656C6C6F');

SELECT * FROM datatype_demo;

SELECT
    typeof(integer_value) AS integer_type,
    typeof(real_value) AS real_type,
    typeof(text_value) AS text_type,
    typeof(blob_value) AS blob_type
FROM datatype_demo;