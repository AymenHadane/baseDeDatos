CREATE DATABASE IF NOT EXISTS tiendaDB;

USE tiendaDB;

CREATE TABLE IF NOT EXISTS fabricante(
    codigo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombreF VARCHAR(50) NOT NULL 
);

CREATE TABLE IF NOT EXISTS producto(
    codigo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nombreF VARCHAR(50) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    precio DOUBLE PRECISION NOT NULL   
);


INSERT INTO fabricante(nombreF)
VALUES  ('Asus'),
        ('Lenovo'),
        ('Hewlett-Packard'),
        ('Electricidad'),
        ('Samsung'),
        ('Seagate'),
        ('Crucial'),
        ('Gigabyte'),
        ('Huawei'),
        ('Xiaomi');

INSERT INTO producto(nombre, precio, nombreF )
VALUES  ("Disco duro SATA3 1TB", 86.99, "Seagate"),
        ("Memoria RAM DDR4 8GB", 120, "Crucial"),
        ("Disco SSD 1 TB", 150.99, "Samsung"),
        ("GeForce GTX 1050Ti", 185, "Gigabyte"),
        ("GeForce GTX 1080 Xtreme", 755, "Crucial"),
        ("Monitor 24'' LED Full HD", 202, "Asus"),
        ("Monitor 27'' LED Full HD", 245.99, "Asus"),
        ("Portátil Yoga 520", 559, "Lenovo"),
        ("Portátil Ideapad 320", 444, "Lenovo"),
        ("Impresora HP Deskjet 37202", 59.99, "Hewlett-Packard"),
        ("Impresora HP Laserjet Pro M26nw", 180, "Hewlett-Packard");

