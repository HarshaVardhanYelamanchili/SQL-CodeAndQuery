INSERT INTO electronic_components (
    component_id,
    component_name,
    component_type,
    operating_voltage,
    quantity
)
VALUES
    (1, 'LED', 'Diode', 2.0, 50),
    (2, 'Zener Diode', 'Diode', 5.1, 25),
    (3, 'NE555', 'Integrated Circuit', 5.0, 15),
    (4, 'Arduino Uno', 'Microcontroller Board', 5.0, 5),
    (5, 'ESP32', 'Microcontroller', 3.3, 10);

SELECT * FROM electronic_components;