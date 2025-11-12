CREATE TABLE Alumnos (
    ID INT AUTO_INCREMENT PRIMARY KEY ,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL UNIQUE,
    Edad INT,
    CorreoElectronico VARCHAR(100) UNIQUE
    activo BOOLEAN DEFAULT TRUE

);


INSERT INTO Alumnos (ID, Nombre, Apellido, Edad, CorreoElectronico)
VALUES (1,'Diego', 'Boscan', 20, 'diego.boscan@email.com');


INSERT INTO Alumnos (Nombre, Apellido, Edad, CorreoElectronico)VALUES
(2,'Rosty', 'Perez', 19, 'rosty.perez@email.com'),
(3,'Janso', 'Rios', 27, 'janso.rios@email.com');

SELECT * FROM Alumnos;

SELECT Nombre, CorreoElectronico FROM Alumnos;

SELECT *
FROM Alumnos
WHERE Edad = 27;

CREATE TABLE Cursos (
    id_curso VARCHAR(10) PRIMARY KEY,
    nombre_curso VARCHAR(150),
    creditos INTEGER
);

INSERT INTO Cursos (id_curso, nombre_curso, creditos)
VALUES ('CS101', 'Programación Básica', 4),
       ('MATH200', 'Cálculo Avanzado', 5);
       
SELECT * FROM Cursos;

UPDATE usuario
SET CorreoElectronico = 'Diegoboscan12.nuevo@email.com'
WHERE id = 1;

DELETE FROM usuarios WHERE id = 3;

SELECT *
FROM Alumnos
WHERE edad > 20 AND nombre = 'janso';

SELECT *
FROM Alumnos
ORDER BY apellido ASC;

FROM Alumnos
WHERE email LIKE '%.email.com';

SELECT COUNT(*) AS total_alumnos
FROM Alumnos;

CREATE TABLE Inscripciones (
    id_inscripcion INT AUTO_INCREMENT PRIMARY KEY, 
    id_alumno INT,
    id_curso VARCHAR(10),
    FOREIGN KEY (id_alumno) REFERENCES Alumnos(id),
    FOREIGN KEY (id_curso) REFERENCES Cursos(id_curso)
);

INSERT INTO Inscripciones (id_alumno, id_curso)
VALUES
(1, 'CS101'),
(1, 'MATH200'),
(2, 'CS101');


SELECT 
    A.nombre, 
    A.apellido, 
    C.nombre_curso
FROM 
    Alumnos AS A
INNER JOIN 
    Inscripciones AS I ON A.id = I.id_alumno
INNER JOIN 
Cursos AS C ON I.id_curso = C.id_curso;

SELECT 
    C.nombre_curso,
    COUNT(I.id_alumno) AS cantidad_inscritos
FROM 
    Cursos AS C
INNER JOIN 
    Inscripciones AS I ON C.id_curso = I.id_curso
GROUP BY 
    C.nombre_curso;
