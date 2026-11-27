-- Ejercicio 1: Creación de la tabla ParaiZooHuesped
CREATE TABLE IF NOT EXISTS ParaiZooHuesped (
    id_huesped       INTEGER PRIMARY KEY,
    animal           VARCHAR(50)  NOT NULL,
    nombre_animal    VARCHAR(60)  NOT NULL,
    sexo             VARCHAR(10)  NOT NULL CHECK (sexo IN ('Macho', 'Hembra')),
    fecha_nac        DATE,
    especie          VARCHAR(20)  NOT NULL CHECK (especie IN ('Carnívoro', 'Herbívoro')),
    fecha_alta       DATE         NOT NULL,
    comida_diaria_kg DECIMAL(5,2) NOT NULL CHECK (comida_diaria_kg >= 0),
    num_jaula        INT          NOT NULL,
    peso_inicial_kg  DECIMAL(6,2) NOT NULL CHECK (peso_inicial_kg > 0)
);

-- Ejercicio 2: Inserción de Parches (cumple 2 años el 20/09/2019 -> nacido el 20/09/2017)
INSERT INTO ParaiZooHuesped (
    animal, nombre_animal, sexo, fecha_nac, especie,
    fecha_alta, comida_diaria_kg, num_jaula, peso_inicial_kg
)
VALUES (
    'Conejo', 'Parches', 'Macho', '2017-09-20', 'Herbívoro',
    '2019-09-13', 0.25, 24, 1.50
);

-- Ejercicio 3: Inserción de Spirit y Perla
INSERT INTO ParaiZooHuesped (
    animal, nombre_animal, sexo, fecha_nac, especie,
    fecha_alta, comida_diaria_kg, num_jaula, peso_inicial_kg
)
VALUES (
    'Caballo', 'Spirit', 'Macho', '2009-08-07', 'Herbívoro',
    '2019-10-02', 3.00, 15, 230.00
);

INSERT INTO ParaiZooHuesped (
    animal, nombre_animal, sexo, fecha_nac, especie,
    fecha_alta, comida_diaria_kg, num_jaula, peso_inicial_kg
)
VALUES (
    'Pava', 'Perla', 'Hembra', '2018-09-21', 'Herbívoro',
    '2019-10-02', 0.50, 23, 42.00
);

-- Ejercicio 4: Inserción de Fresa (se omite fecha_nac al desconocerse la edad)
INSERT INTO ParaiZooHuesped (
    animal, nombre_animal, sexo, especie,
    fecha_alta, comida_diaria_kg, num_jaula, peso_inicial_kg
)
VALUES (
    'Tigre', 'Fresa', 'Hembra', 'Carnívoro',
    '2019-11-20', 4.00, 31, 42.00
);

-- Ejercicio 5: Inserción de Nilo (se omite fecha_nac al desconocerse la edad)
INSERT INTO ParaiZooHuesped (
    animal, nombre_animal, sexo, especie,
    fecha_alta, comida_diaria_kg, num_jaula, peso_inicial_kg
)
VALUES (
    'Cocodrilo', 'Nilo', 'Macho', 'Carnívoro',
    '2019-12-12', 5.00, 47, 44.00
);

-- Comprobación de registros insertados
SELECT *
FROM ParaiZooHuesped;