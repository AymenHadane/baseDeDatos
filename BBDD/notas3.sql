CREATE DATABASE IF NOT EXISTS institutoDB; 

USE institutoDB;

CREATE TABLE IF NOT EXISTS Familia(
    Cod_Familia INTEGER PRIMARY KEY,
    Nombre_Familia VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS Titulo(
    Cod_Titulo INTEGER PRIMARY KEY,
    Nombre_Titulo VARCHAR(50) NOT NULL,
    Grado VARCHAR (1),
    Cod_Familia INTEGER NOT NULL ,
    FOREIGN KEY (Cod_Familia) REFERENCES Familia(Cod_Familia)
);

CREATE TABLE IF NOT EXISTS Modulo(
    Cod_Modulo INTEGER PRIMARY KEY,
    Nombre_Mod VARCHAR(50) NOT NULL,
    Horas INTEGER NOT NULL,
    Cod_Titulo INTEGER NOT NULL, 
    FOREIGN KEY (Cod_Titulo) REFERENCES Titulo(Cod_Titulo)
);

CREATE TABLE IF NOT EXISTS Alumno(
    Cod_Alu INTEGER PRIMARY KEY,
    DNI VARCHAR (9) NOT NULL, 
    Nombre VARCHAR(50) NOT NULL,
    Apellidos VARCHAR (50) NOT NULL,
    Fecha_Nac DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS Matriculado(
    Cod_Alu INTEGER NOT NULL, 
    FOREIGN KEY (Cod_Alu)REFERENCES Alumno(Cod_Alu),
    Cod_Modulo INTEGER NOT NULL,
    FOREIGN KEY(Cod_Modulo) REFERENCES Modulo(Cod_Modulo),
    Año YEAR NOT NULL,
    Nota_Final INT
);

INSERT INTO Familia (Cod_Familia, Nombre_Familia)
VALUES  (1, 'Informática'),
        (2, 'Imagen y Sonido'),
        (3, 'Administración'),
        (4, 'Electricidad'),
        (5, 'Comercio'),
        (6, 'Sanidad'),
        (7, 'Madera'),
        (8, 'Química'),
        (9, 'Textil'),
        (10, 'Transporte');

INSERT INTO Titulo (Cod_Titulo, Nombre_Titulo, Grado, Cod_Familia)
VALUES  (101, 'SMR', 'M', 1),
        (102, 'ASIR', 'S', 1),
        (103, 'DAW', 'S', 1),
        (104, 'DAM', 'S', 1),
        (105, 'Video DJ', 'M', 2),
        (106, 'Administración', 'M', 3),
        (107, 'Electromecánica', 'M', 4),
        (108, 'Comercio y Marketing', 'M', 5),
        (109, 'Cuidados Auxiliares', 'M', 6),
        (110, 'Laboratorio', 'S', 8);

INSERT INTO Modulo (Cod_Modulo, Nombre_Mod, Horas, Cod_Titulo)
VALUES  (501, 'Redes', 200, 103),
        (502, 'BBDD', 180, 103),
        (503, 'Lenguajes', 220, 103),
        (504, 'Entornos', 99, 103),
        (505, 'Sistemas', 180, 101),
        (506, 'Inglés', 120, 101),
        (507, 'FOL', 90, 101),
        (508, 'Programación', 240, 104),
        (509, 'Empresa', 80, 104),
        (510, 'Hardware', 150, 102);

INSERT INTO Alumno (Cod_Alu, DNI, Nombre, Apellidos, Fecha_Nac)
VALUES  (1, '12345678A', 'Ana','Torres Ruiz', 2001-04-12),
        (2, '23456789B','Luis','Martínez Pérez', 2000-11-25),
        (3, '34567891C','Sara','López Cano', 2002-07-04),
        (4, '98765432D','Pablo','Gómez Ruiz', 1999-02-17),
        (5, '11223344E','Marta','Sánzchez León', 2001-10-30),
        (6, '55667788F','Iván','Pastor Ruiz', 2003-01-13),
        (7, '44332211G','Elena','Rubio Díaz', 2001-06-11),
        (8, '66778899H','Mario','Ortega Gil', 2000-12-22),
        (9, '99887766J','Clara','Molino Ríos', 2002-09-09),
        (10, '22113344K','David','Torres Vela', 2001-03-03);

INSERT INTO Matriculado (Cod_Alu, Cod_Modulo, Año, Nota_Final)
VALUES  (1, 501, 2022, 7),
        (2, 501, 2022, 6),
        (3, 502, 2022, 8),
        (4, 503, 2021, 9),
        (5, 504, 2021),
        (6, 502, 2023, 5),
        (7, 503, 2023, 7),
        (8, 501, 2021),
        (9, 504, 2022, 6),
        (10, 502, 2021, 4);



SELECT *
    FROM Alumno;

SELECT Nombre, Apellidos, DNI
    FROM Alumno;

SELECT Nombre_Mod, Horas
    FROM Modulo;

SELECT Nombre_Titulo, Grado
    FROM Titulo

SELECT *
    FROM Matriculado
    WHERE Nota_Final>7;

Select 

