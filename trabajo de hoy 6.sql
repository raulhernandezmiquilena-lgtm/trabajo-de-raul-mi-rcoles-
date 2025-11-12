CREATE TABLE Cursos (
    id_curso VARCHAR(10) PRIMARY KEY,
    nombre_curso VARCHAR(150),
    creditos INTEGER
);

INSERT INTO Cursos (id_curso, nombre_curso, creditos)
VALUES ('CS101', 'Programación Básica', 4),
       ('MATH200', 'Cálculo Avanzado', 5);
       
SELECT * FROM Cursos;