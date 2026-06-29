CREATE TABLE estudiantes (
	id SERIAL PRIMARY KEY,
	nombre_completo VARCHAR(100) NOT NULL,
	correo_electronico VARCHAR(100) NOT NULL,
	genero VARCHAR(100) NOT NULL, 
	identificacion VARCHAR(100) NOT NULL UNIQUE,
	carrera VARCHAR(100) NOT NULL, 
	fecha_nacimiento VARCHAR(100) NOT NULL, 
	fecha_ingreso VARCHAR(100) NOT NULL
);

CREATE TABLE docentes (
    id_docente SERIAL PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    correo_institucional VARCHAR(100) NOT NULL UNIQUE,
    departamento_academico VARCHAR(100) NOT NULL,
    anios_experiencia INT NOT NULL CHECK (>0)
);

