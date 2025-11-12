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