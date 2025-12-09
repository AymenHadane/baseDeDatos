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

DESCRIBE proveedores;
DESCRIBE componentes;
DESCRIBE articulos;
DESCRIBE envios;


ALTER TABLE comarcas
ALTER COLUMN comarcas INT NOT NULL



INSERT INTO comarcas (id_comarca, nombre_comarca, extension_comarca)
VALUES  (1, 'Valle Del Guadalenti', 10000),
        (2, 'Huerta de Murcia', 25000),
        (3, 'Campo de Cartagena', 20000),
        (4, 'Altiplano', 5000);

SELECT * FROM comarcas;


INSERT INTO municipios(id_municipio, nombre_municipio, habitantes_municipio, id_comarca)
VALUES  (1, 'Lorca', 100000, 1),
        (2, 'Murcia', 400000, 2),    
        (3, 'Cartagena', 250000, 3),
        (4, 'Totana', 30000, 1),
        (5, 'Yecla', 35000, 4),
        (6, 'San Javier', 22000, 3),
        (7, 'Molina de Segura', 45000, 2);

SELECT * FROM municipios;


INSERT INTO ciudadanos(DNI_ciudadano, nombre_ciudadano, apellidos_ciudadano, telefono_ciudadano, id_municipio)
VALUES  ('11111111A', 'Adolfo', 'Martin', 666666666, 1),
        ('22222222B', 'Miguelito', 'Re', 677777777, 2),
        ('33333333K', 'Nerea', 'Sanchez', 688888888, 3),
        ('44444444D', 'Josue', 'Mollo', 699999999, 4),
        ('55555555E', 'Alvaro', 'Sanchez', 600000000, 5),
        ('66666666F', 'Francisco', 'Guerrero', 611111111, 6),
        ('77777777G', 'Jose', 'Peñarrieta', 622222222, 1);

SELECT * FROM ciudadanos;


SELECT DNI_ciudadano, nombre_ciudadano, telefono_ciudadano FROM ciudadanos; 


SELECT  DNI_ciudadano AS 'DNI',
        nombre_ciudadano AS 'nombre',
        telefono_ciudadano AS 'telefono' 
FROM ciudadanos;

CREATE DATABASE clientesDB;
CREATE TABLE customer;
    CREATE TABLE IF NOT EXISTS customer(
    CustomerID INTEGER PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    ContactName VARCHAR (100) NOT NULL,
    Address VARCHAR(100) NOT NULL,
    City VARCHAR(150) NOT NULL,
    PostalCode VARCHAR(100) NOT NULL,
    Country VARCHAR(100) NOT NULL
    );

CREATE TABLE customerDAW;
    CREATE TABLE IF NOT EXISTS customerDAW(
    CustomerID INTEGER PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    ContactName VARCHAR (100) NOT NULL,
    Address VARCHAR(100) NOT NULL,
    City VARCHAR(150) NOT NULL,
    PostalCode VARCHAR(100) NOT NULL,
    Country VARCHAR(100) NOT NULL
    );

INSERT INTO customerDAW
VALUES  (1, 'Alfreds Futterkiste', 'Maria Anders', 'Obere Str. 57', 'Berlin', '12209', 'Germany'),
        (2, 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Avda. de la Constitución 2222', 'México D.F.', '05021', 'Mexico'),    
        (3, 'Antonio Moreno Taquería', 'Antonio Moreno', 'Mataderos 2312', 'México D.F.', '05023', 'Mexico'),
        (4, 'Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
        (5, 'Berglunds snabbköp', 'Christina Berglund', 'Berguvsvägen 8', 'Luleå', 'S-958 22', 'Sweden');

INSERT INTO customer
VALUES  (1, 'Alfreds Futterkiste', 'Maria Anders', 'Obere Str. 57', 'Berlin', '12209', 'Germany'),
        (2, 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Avda. de la Constitución 2222', 'México D.F.', '05021', 'Mexico'),    
        (3, 'Antonio Moreno Taquería', 'Antonio Moreno', 'Mataderos 2312', 'México D.F.', '05023', 'Mexico'),
        (4, 'Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
        (5, 'Berglunds snabbköp', 'Christina Berglund', 'Berguvsvägen 8', 'Luleå', 'S-958 22', 'Sweden'),
        (6, 'Blauer See Delikatessen', 'Hanna Moos', 'Forsterstr. 57', 'Mannheim', '68306', 'Germany'),
        (7, 'Blondel père et fils', 'Frédérique Citeaux', '24, place Kléber', 'Strasbourg', '67000', 'France'),
        (8, 'Bólido Comidas preparadas', 'Martín Sommer', 'C/ Araquil, 67', 'Madrid', '28023', 'Spain'),
        (9, 'Bon app', 'Laurence Lebihans', '12, rue des Bouchers', 'Marseille', '13008', 'France'),    
        (10, 'Bottom-Dollar Marketse', 'Elizabeth Lincoln',' Lincoln	23 Tsawassen Blvd.','Tsawassen', 'T2F 8M4', 'Canada'),
        (11, 'Bs Beverages','Victoria Ashworth', 'Fauntleroy Circus', 'London', 'EC2 5NT', 'UK'),
        (12, 'Cactus Comidas para llevar', 'Patricio Simpson','Cerrito 333','Buenos Aires', '1010', 'Argentina'),
        (13, 'Centro comercial Moctezuma', 'Francisco Chang', 'Sierras de Granada 9993', 'México D.F.', '05022', 'Mexico'),
        (14, 'Chop-suey Chinese', 'Yang Wang', 'Hauptstr. 29', 'Bern', '3012', 'Switzerland'),
        (15, 'Comércio Mineiro', 'Pedro Afonso', 'Av. dos Lusíadas, 23', 'São Paulo', 'London', '05432-043', 'Brazil'),
        (16, 'Consolidated Holdings', 'Elizabeth Brown', 'Berkeley Gardens 12 Brewery', 'Aachen', 'WX1 6LT', 'UK'),    
        (17, 'Drachenblut Delikatessend', 'Sven Ottlieb', 'Walserweg 21', 'Nantes', '52066', 'Germany'),
        (18, 'Du monde entier', 'Janine Labrune', '67, rue des Cinquante Otages', '44000', 'France'),
        (19, 'Eastern Connection', 'Ann Devon', '35 King George', 'London', 'WX3 6FW', 'UK'),
        (20, 'Ernst Handel', 'Roland Mendel', 'Kirchgasse 6', 'Graz', '8010', 'Austria');

INSERT INTO customer
VALUES
(1, 'Alfreds Futterkiste', 'Maria Anders', 'Obere Str. 57', 'Berlin', '12209', 'Germany'),
(2, 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Avda. de la Constitución 2222', 'México D.F.', '05021', 'Mexico'),
(3, 'Antonio Moreno Taquería', 'Antonio Moreno', 'Mataderos 2312', 'México D.F.', '05023', 'Mexico'),
(4, 'Around the Horn', 'Thomas Hardy', '120 Hanover Sq.', 'London', 'WA1 1DP', 'UK'),
(5, 'Berglunds snabbköp', 'Christina Berglund', 'Berguvsvägen 8', 'Luleå', 'S-958 22', 'Sweden'),
(6, 'Blauer See Delikatessen', 'Hanna Moos', 'Forsterstr. 57', 'Mannheim', '68306', 'Germany'),
(7, 'Blondel père et fils', 'Frédérique Citeaux', '24, place Kléber', 'Strasbourg', '67000', 'France'),
(8, 'Bólido Comidas preparadas', 'Martín Sommer', 'C/ Araquil, 67', 'Madrid', '28023', 'Spain'),
(9, 'Bon app’', 'Laurence Lebihans', '12, rue des Bouchers', 'Marseille', '13008', 'France'),
(10, 'Bottom-Dollar Marketse', 'Elizabeth Lincoln', '23 Tsawassen Blvd.', 'Tsawassen', 'T2F 8M4', 'Canada'),
(11, 'B''s Beverages', 'Victoria Ashworth', 'Fauntleroy Circus', 'London', 'EC2 5NT', 'UK'),
(12, 'Cactus Comidas para llevar', 'Patricio Simpson', 'Cerrito 333', 'Buenos Aires', '1010', 'Argentina'),
(13, 'Centro comercial Moctezuma', 'Francisco Chang', 'Sierras de Granada 9993', 'México D.F.', '05022', 'Mexico'),
(14, 'Chop-suey Chinese', 'Yang Wang', 'Hauptstr. 29', 'Bern', '3012', 'Switzerland'),
(15, 'Comércio Mineiro', 'Pedro Afonso', 'Av. dos Lusíadas, 23', 'São Paulo', '05432-043', 'Brazil'),
(16, 'Consolidated Holdings', 'Elizabeth Brown', 'Berkeley Gardens 12 Brewery', 'London', 'WX1 6LT', 'UK'),
(17, 'Drachenblut Delikatessend', 'Sven Ottlieb', 'Walserweg 21', 'Aachen', '52066', 'Germany'),
(18, 'Du monde entier', 'Janine Labrune', '67, rue des Cinquante Otages', 'Nantes', '44000', 'France'),
(19, 'Eastern Connection', 'Ann Devon', '35 King George', 'London', 'WX3 6FW', 'UK'),
(20, 'Ernst Handel', 'Roland Mendel', 'Kirchgasse 6', 'Graz', '8010', 'Austria');


SELECT CustomerName, Country FROM customerDAW;

SELECT DISTINCT City FROM customer;

SELECT DISTINCT Country FROM customerDAW;

SELECT COUNT(DISTINCT City) FROM customer;

SELECT COUNT(DISTINCT Country) FROM customerDAW;

SELECT * 
    FROM customer
    WHERE City ='London';

    
SELECT * 
    FROM customerDAW
    WHERE Country ='Germany';


SELECT * 
    FROM customer
    WHERE PostalCode >'05022';