SELECT 
    C.nombre_curso,
    COUNT(I.id_alumno) AS cantidad_inscritos
FROM 
    Cursos AS C
INNER JOIN 
    Inscripciones AS I ON C.id_curso = I.id_curso
GROUP BY 
    C.nombre_curso;