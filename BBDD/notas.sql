CREATE DATABASE IF NOT EXISTS padronDB;

SHOW DATABASES;

USE padronDB;

CREATE TABLE IF NOT EXISTS ciudadanos(
    DNI_ciudadano VARCHAR(9) PRIMARY KEY,
    nombre_ciudadano VARCHAR(100) NOT NULL,
    apellidos_ciudadano VARCHAR(150) NOT NULL, 
    telefono_ciudadano INTEGER CHECK (telefono_ciudadano LIKE `9________` OR telefono_ciudadano LIKE `6________` OR telefono_ciudadano LIKE `7________` ), 
    id_municipio INTEGER FOREIGN KEY REFERENCES municipios(id_municipio)
);
CREATE TABLE IF NOT EXISTS comarcas (
    id_comarca INTEGER PRIMARY KEY,
    nombre_comarca VARCHAR(100) NOT NULL,
    extension_comarca DECIMAL(10,2) NOT NULL
);
CREATE TABLE IF NOT EXISTS municipios(
    id_municipio INTEGER PRIMARY KEY,
    nombre_municipio VARCHAR(100) NOT NULL,
    habitantes_municipio INTEGER NOT NULL,
    id_comarca INTEGER FOREIGN KEY REFERENCES comarcas(id_comarca)
);

/*Modificacion de la FK*/

CREATE TABLE IF NOT EXISTS municipios(
    id_municipio INTEGER PRIMARY KEY,
    nombre_municipio VARCHAR(100) NOT NULL,
    habitantes_municipio INTEGER NOT NULL,
    id_comarca INTEGER NOT NULL,
    
    FOREIGN KEY (id_comarca) REFERENCES comarcas(id_comarca)
);

CREATE TABLE IF NOT EXISTS ciudadanos(
    DNI_ciudadano VARCHAR(9) PRIMARY KEY,
    nombre_ciudadano VARCHAR(100) NOT NULL,
    apellidos_ciudadano VARCHAR(150) NOT NULL, 
    telefono_ciudadano INTEGER,
    id_municipio INTEGER NOT NULL,
    FOREIGN KEY (id_municipio) REFERENCES municipios(id_municipio)
);

SHOW TABLES;                                                                                                                                              

DESCRIBE ciudadanos;

/*Cambiar los datos de una tabla*/
ALTER TABLE ciudadanos
MODIFY nombre_ciudadano VARCHAR(150) NOT NULL;

CREATE TABLE Persons(
    ID int NOT NULL,
    LastName VARCHAR (255) NOT NULL,
    FirstName VARCHAR (255),
    Age INT,
    CHECK(Age>=18)
);
INSERT INTO Persons (ID,LastName,FirstName,Age)(
    VALUES(1, Aymen ,Hadane ,19)
)

CREATE DATABASE IF NOT EXISTS almacenDB;

USE almacenDB;

CREATE TABLE IF NOT EXISTS proveedores(
    id_P INTEGER PRIMARY KEY,
    pnombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    ciudad VARCHAR(150) NOT NULL
);
CREATE TABLE IF NOT EXISTS componentes(
    id_C INTEGER PRIMARY KEY,
    cnombre VARCHAR(100) NOT NULL,
    color VARCHAR (100) NOT NULL,
    peso INTEGER NOT NULL,
    ciudad VARCHAR(150) NOT NULL
);
CREATE TABLE IF NOT EXISTS articulos(
    id_T INT PRIMARY KEY,
    tnombre VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50) NOT NULL
);
CREATE TABLE IF NOT EXISTS envios(
    id_P INTEGER NOT NULL,
    id_C INTEGER NOT NULL,
    id_T INTEGER NOT NULL,
    cantidad INTEGER NOT NULL,
    
    FOREIGN KEY (id_P) REFERENCES proveedores(id_P),
    FOREIGN KEY (id_C) REFERENCES componentes(id_C),
    FOREIGN KEY (id_T) REFERENCES articulos(id_T)

);




USE almacenDB
INSERT INTO proveedores (id_P, pnombre, categoria, ciudad)
VALUES  (1, 'CARLOS', 20, 'SEVILLA'),
        (2, 'JUAN', 10, 'MADRID'),
        (3, 'JOSE', 30, 'SEVILLA'),
        (4, 'INMA', 20, 'SEVILLA'),
        (5, 'EVA', 30, 'CACERES');

SELECT * FROM proveedores;

INSERT INTO componentes (id_C, cnombre, color, peso, ciudad)
VALUES  (1, 'X3A', 'ROJO', 12, 'SEVILLA'),
        (2, 'B85', 'VERDE', 17, 'MADRID'),
        (3, 'C4B', 'AZUL', 17, 'MALAGA'),
        (4, 'C4B', 'ROJO', 14, 'SEVILLA'),
        (5, 'VT8', 'AZUL', 12, 'MADRID'),
        (6, 'C30', 'ROJO', 19, 'SEVILLA');

SELECT * FROM componentes;

INSERT INTO articulos (id_T, tnombre, ciudad)
VALUES  (1, 'CLASIFICADORA', 'MADRID'),
        (2, 'PERFORADORA', 'MALAGA'),
        (3, 'LECTORA', 'CACERES'),
        (4, 'CONSOLA', 'CACERES'),
        (5, 'MEZCLADORA', 'SEVILLA'),
        (6, 'TERMINAL', 'BARCELONA'),
        (7, 'CINTA', 'SEVILLA');

SELECT * FROM articulos;

INSERT INTO envios (id_P, id_C, id_T, cantidad)
VALUES  (1, 1, 1, 200),
        (1, 1, 4, 700),
        (2, 3, 1, 400),
        (2, 3, 2, 200),
        (2, 3, 3, 200),
        (2, 3, 4, 500),
        (2, 3, 5, 600),
        (2, 3, 6, 400),
        (2, 3, 7, 800),
        (2, 5, 2, 100),
        (3, 3, 1, 200),
        (3, 4, 2, 500),
        (4, 6, 3, 300),
        (4, 6, 7, 300),
        (5, 2, 2, 200),
        (5, 2, 4, 100),
        (5, 5, 4, 500),
        (5, 5, 7, 100),
        (5, 6, 2, 200),
        (5, 1, 4, 100),
        (5, 3, 4, 200),
        (5, 4, 4, 800),
        (5, 5, 5, 400),
        (5, 6, 4, 200);

SELECT * FROM envios;

SELECT COUNT(*) FROM envios WHERE id_P = 4;

SELECT DISTINCT * FROM envios WHERE id_T = 2;

SELECT id_P FROM envios WHERE cantidad = 500;