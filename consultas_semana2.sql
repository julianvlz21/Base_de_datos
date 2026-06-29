/*TASK 3
*/
--Listar todos los estudiantes con sus inscripciones y cursos (JOIN).
SELECT 
	e.nombre_completo AS estudiante,
	c.nombre AS curso,
	COUNT(i.id) AS incripcion
	FROM estudiantes e
	JOIN inscripciones i
	ON e.id = i.id_estudiante
	JOIN cursos c
	ON i.id_curso = c.id
	GROUP BY estudiante, curso;

--Listar cursos dictados por docentes con > 5 años de experiencia.
SELECT
	c.nombre AS curso,
	d.id AS docente_id
	FROM cursos c
	JOIN docentes d
	ON c.id_docente = d.id
	WHERE (anios_experiencia > 5)
	GROUP BY curso, docente_id

--Obtener promedio de calificaciones por curso (GROUP BY + AVG).
SELECT
	c.nombre AS curso,
	AVG (i.calificacion_final) AS promedio
	FROM cursos c
	JOIN inscripciones i
	ON c.id = i.id_curso
	GROUP BY curso

--Mostrar estudiantes inscritos en más de un curso (HAVING COUNT(*) > 1).
SELECT
	e.nombre_completo AS estudiante
	FROM estudiantes e
	JOIN inscripciones i
	ON e.id = i.id_estudiante
	GROUP BY estudiante
	HAVING COUNT(i.id_curso)>1

--ALTER TABLE: agregar columna estado_academico a estudiantes.
ALTER TABLE estudiantes
ADD COLUMN estado_academico VARCHAR(100);

UPDATE estudiantes
SET estado_academico = 'activo'
WHERE id IN (1,3,5)
--WHERE id = 1 OR id = 3 OR id = 5--

UPDATE estudiantes
SET estado_academico = 'inactivo'
WHERE id IN (2,4)

--Eliminar un docente y observar el efecto en cursos (revisar ON DELETE en la FK).
ALTER TABLE cursos 
DROP CONSTRAINT fk_cursos_docentes;

ALTER TABLE cursos
ADD CONSTRAINT fk_cursos_docentes
FOREIGN KEY (id_docente) REFERENCES docentes(id) ON DELETE CASCADE

DELETE FROM docentes
WHERE id = 2 --No permite eliminar pues, aún esta vinculada a la tabla de incripciones

--Consultar cursos con más de 2 estudiantes inscritos (GROUP BY + COUNT + HAVING).
SELECT 
	c.nombre AS curso,
	COUNT (e.id) AS n_estudiante
	FROM cursos c
	JOIN inscripciones i
	ON c.id = i.id_curso
	JOIN estudiantes e
	ON i.id_estudiante = e.id
	GROUP BY curso
	HAVING COUNT(e.id) > 2

/*TASK 4
*/
--Estudiantes cuya calificación promedio sea > promedio general (AVG() + subconsulta).
SELECT
	e.nombre_completo AS estudiante,
	AVG(i.calificacion_final) AS promedio
	FROM estudiantes e
	JOIN inscripciones i
	ON e.id = i.id_estudiante
	GROUP BY estudiante
	HAVING AVG(i.calificacion_final) > (SELECT AVG(calificacion_final) FROM inscripciones)

--Nombres de carreras con estudiantes inscritos en cursos del semestre ≥ 2 (IN o EXISTS).
SELECT DISTINCT e.carrera
	FROM estudiantes e
	WHERE e.id IN (
	    SELECT i.id_estudiante
	    FROM inscripciones i
	    JOIN cursos c ON i.id_curso = c.id
	    WHERE c.semestre >= 2
);
/*	
ALTER TABLE cursos
DROP semestre

ALTER TABLE cursos
ADD COLUMN semestre NUMERIC

UPDATE cursos
SET semestre = CASE 
    WHEN id = 3 THEN 2
    WHEN id = 4 THEN 3
END
WHERE id IN (3, 4);
*/

--Usar ROUND, SUM, MAX, MIN, COUNT para obtener indicadores.

/*TASK 5
*/
--Crea la vista vista_historial_academico que muestre: nombre del estudiante, nombre del curso, nombre del docente, semestre y calificación final.
SELECT
	e.nombre_completo AS estudiante,
	c.nombre AS curso,
	d.nombre_completo AS docente,
	i.calificacion_final AS calificacion
	FROM docentes d
	JOIN cursos c
	ON d.id = c.id_docente
	JOIN inscripciones i
	ON c.id = i.id_curso
	JOIN estudiantes e
	ON i.id_estudiante = i.id
	GROUP BY estudiante, curso, docente, calificacion 

SELECT * FROM docentes
SELECT * FROM cursos
SELECT * FROM inscripciones
SELECT * FROM estudiantes