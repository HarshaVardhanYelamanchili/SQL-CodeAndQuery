CREATE TABLE IF NOT EXISTS electronic_components (
    component_id INTEGER PRIMARY KEY,
    component_name TEXT NOT NULL,
    component_type TEXT,
    operating_voltage REAL,
    quantity INTEGER DEFAULT 0 CHECK (quantity >= 0),
    datasheet BLOB
);

PRAGMA table_info(electronic_components);