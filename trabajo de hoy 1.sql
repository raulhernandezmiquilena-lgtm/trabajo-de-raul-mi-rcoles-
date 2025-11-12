CREATE DATABASE Alumnos;

USE Alumnos;

CREATE TABLE Alumnos (
    ID INT AUTO_INCREMENT PRIMARY KEY ,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL UNIQUE,
    Edad INT,
    CorreoElectronico VARCHAR(100) UNIQUE
    activo BOOLEAN DEFAULT TRUE

);