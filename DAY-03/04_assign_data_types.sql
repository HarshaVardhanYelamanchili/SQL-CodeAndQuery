CREATE TABLE electronic_components (
    component_id INTEGER PRIMARY KEY,
    component_name TEXT,
    voltage REAL,
    quantity INTEGER,
    is_available INTEGER
);

INSERT INTO electronic_components VALUES
(1, 'LED', 2.0, 50, 1),
(2, 'Zener Diode', 5.1, 25, 1),
(3, 'Voltage Regulator', 12.0, 0, 0);

SELECT * FROM electronic_components;

PRAGMA table_info(electronic_components);