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