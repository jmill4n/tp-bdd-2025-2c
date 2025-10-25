SELECT * FROM gd_esquema.Maestra

CREATE SCHEMA LOS_NORMALIZADORES;

CREATE TABLE LOS_NORMALIZADORES.provincia(
	id_provincia SMALLINT IDENTITY(1,1) PRIMARY KEY,
	nombre_provincia VARCHAR(50)
)

CREATE TABLE LOS_NORMALIZADORES.localidad(
	id_localidad SMALLINT IDENTITY(1,1) PRIMARY KEY,
	nombre_localidad VARCHAR(50)
)

INSERT INTO LOS_NORMALIZADORES.localidad (nombre_localidad)
	SELECT DISTINCT Alumno_Localidad FROM gd_esquema.Maestra
	WHERE Alumno_Localidad IS NOT NULL

INSERT INTO LOS_NORMALIZADORES.localidad (nombre_localidad)
	SELECT DISTINCT Profesor_Localidad FROM gd_esquema.Maestra
	WHERE Profesor_Localidad NOT IN (SELECT nombre_localidad FROM LOS_NORMALIZADORES.localidad)
	AND Profesor_Localidad IS NOT NULL

INSERT INTO LOS_NORMALIZADORES.localidad (nombre_localidad)
	SELECT DISTINCT Sede_Provincia FROM gd_esquema.Maestra
	WHERE Sede_Provincia NOT IN (SELECT nombre_localidad FROM LOS_NORMALIZADORES.localidad)
	AND Sede_Provincia IS NOT NULL


INSERT INTO LOS_NORMALIZADORES.provincia (nombre_provincia)
	SELECT DISTINCT Alumno_Provincia 
	FROM gd_esquema.Maestra
	WHERE Alumno_Provincia IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.alumno(
	legajo_alumno INT PRIMARY KEY,
	dni INT,
	id_provincia SMALLINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad SMALLINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre VARCHAR(50),
	apellido VARCHAR(50),
	fecha_nacimiento DATETIME,
	mail VARCHAR(255),
	direccion VARCHAR(255),
	telefono INT,
)

INSERT INTO LOS_NORMALIZADORES.alumno (legajo_alumno, dni, id_provincia, id_localidad, nombre, apellido, fecha_nacimiento, mail, direccion, telefono)
	SELECT DISTINCT Alumno_Legajo, 
		   Alumno_Dni,
		   p.id_provincia,
		   l.id_localidad,
		   Alumno_nombre, 
		   Alumno_Apellido, 
		   Alumno_FechaNacimiento, 
		   Alumno_Mail, 
		   Alumno_Direccion, 
		   Alumno_Telefono 
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.provincia p ON (p.nombre_provincia = Alumno_Provincia)
		INNER JOIN LOS_NORMALIZADORES.localidad l ON (l.nombre_localidad = Alumno_Localidad)
	WHERE Alumno_Legajo IS NOT NULL


CREATE TABLE LOS_NORMALIZADORES.profesor(
	id_profesor INT IDENTITY(1,1) PRIMARY KEY,
	dni INT,
	id_provincia SMALLINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad SMALLINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre VARCHAR(50),
	apellido VARCHAR(50),
	fecha_nacimiento DATETIME,
	mail VARCHAR(255),
	direccion VARCHAR(255),
	telefono INT,
)

INSERT INTO LOS_NORMALIZADORES.profesor(dni, id_provincia, id_localidad, nombre, apellido, fecha_nacimiento, mail, direccion, telefono)
	SELECT DISTINCT  
		   Profesor_Dni,
		   p.id_provincia,
		   l.id_localidad,
		   Profesor_nombre, 
		   Profesor_Apellido, 
		   Profesor_FechaNacimiento, 
		   Profesor_Mail, 
		   Profesor_Direccion, 
		   Profesor_Telefono 
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.provincia p ON (p.nombre_provincia = Profesor_Provincia)
		INNER JOIN LOS_NORMALIZADORES.localidad l ON (l.nombre_localidad = Profesor_Localidad)

CREATE TABLE LOS_NORMALIZADORES.categoria(
	id_categoria INT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(50)
)

INSERT INTO LOS_NORMALIZADORES.categoria (descripcion)
	SELECT DISTINCT Curso_Categoria FROM gd_esquema.Maestra
	WHERE Curso_Categoria IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.institucion(
	id_institucion INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(50),
	razon_social VARCHAR(30),
	cuit VARCHAR(50)
)

INSERT INTO LOS_NORMALIZADORES.institucion( nombre, razon_social, cuit)
	SELECT DISTINCT Institucion_Nombre, Institucion_RazonSocial, Institucion_Cuit FROM gd_esquema.Maestra
	WHERE Institucion_Nombre IS NOT NULL 


CREATE TABLE LOS_NORMALIZADORES.sede(
	id_sede INT IDENTITY(1,1) PRIMARY KEY,
	id_provincia SMALLINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad SMALLINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre VARCHAR(30),
	direccion VARCHAR(70),
	telefono INT,
	mail VARCHAR(100),
	id_institucion INT REFERENCES LOS_NORMALIZADORES.institucion(id_institucion)
)

INSERT INTO LOS_NORMALIZADORES.sede(id_provincia, id_localidad, nombre, direccion, telefono, mail, id_institucion)
	SELECT DISTINCT p.id_provincia, l.id_localidad, Sede_Nombre, Sede_Direccion, Sede_Telefono, Sede_Mail, i.id_institucion
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.provincia p ON (Sede_Localidad = p.nombre_provincia)
		INNER JOIN LOS_NORMALIZADORES.localidad l ON (Sede_Provincia = l.nombre_localidad)
		INNER JOIN LOS_NORMALIZADORES.institucion i ON (Institucion_Nombre = i.nombre)

CREATE TABLE LOS_NORMALIZADORES.turno(
	id_turno INT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(50)
)

INSERT INTO LOS_NORMALIZADORES.turno(descripcion)
	SELECT DISTINCT Curso_Turno FROM gd_esquema.Maestra
	WHERE Curso_Turno IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.curso(
	id_curso INT PRIMARY KEY,
	nombre VARCHAR(50),
	descripcion VARCHAR(250),
	fecha_inicio DATETIME,
	fecha_fin DATETIME,
	duracion_meses SMALLINT,
	precio_mensual DECIMAL(38,2),
	id_profesor INT REFERENCES LOS_NORMALIZADORES.profesor(id_profesor),
	id_categoria INT REFERENCES LOS_NORMALIZADORES.categoria(id_categoria),
	id_sede INT REFERENCES LOS_NORMALIZADORES.sede(id_sede),
	id_turno INT REFERENCES LOS_NORMALIZADORES.turno(id_turno)
)

INSERT INTO LOS_NORMALIZADORES.curso(id_curso, nombre, descripcion, fecha_inicio, fecha_fin, duracion_meses, precio_mensual, id_profesor, id_categoria, id_sede, id_turno)
	SELECT DISTINCT Curso_Codigo, 
					Curso_Nombre, 
					Curso_Descripcion,
					Curso_FechaInicio, 
					Curso_FechaFin, 
					Curso_DuracionMeses, 
					Curso_PrecioMensual,
					p.id_profesor,
					c.id_categoria,
					s.id_sede,
					t.id_turno
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.profesor p ON (p.nombre = Profesor_nombre)
		INNER JOIN LOS_NORMALIZADORES.categoria c ON (c.descripcion = Curso_Categoria)
		INNER JOIN LOS_NORMALIZADORES.sede s ON (s.nombre = Sede_Nombre)
		INNER JOIN LOS_NORMALIZADORES.turno t ON (t.descripcion = Curso_Turno)
	WHERE Curso_Codigo IS NOT NULL



SELECT * FROM LOS_NORMALIZADORES.provincia
SELECT * FROM LOS_NORMALIZADORES.localidad
SELECT * FROM LOS_NORMALIZADORES.alumno
SELECT * FROM LOS_NORMALIZADORES.profesor
SELECT * FROM LOS_NORMALIZADORES.categoria
SELECT * FROM LOS_NORMALIZADORES.institucion
SELECT * FROM LOS_NORMALIZADORES.sede
SELECT * FROM LOS_NORMALIZADORES.turno
SELECT * FROM LOS_NORMALIZADORES.curso

SELECT nombre_localidad FROM LOS_NORMALIZADORES.localidad
WHERE nombre_localidad LIKE 'Carrizal De Abajo'
	OR nombre_localidad LIKE 'San Juan De Dios'
	OR nombre_localidad LIKE 'Retamal'
	OR nombre_localidad LIKE 'Nueva Esperanza'

DROP TABLE LOS_NORMALIZADORES.provincia
DROP TABLE LOS_NORMALIZADORES.localidad
DROP TABLE LOS_NORMALIZADORES.alumno
DROP TABLE LOS_NORMALIZADORES.profesor
DROP TABLE LOS_NORMALIZADORES.sede
DROP TABLE LOS_NORMALIZADORES.categoria
DROP TABLE LOS_NORMALIZADORES.institucion
DROP TABLE LOS_NORMALIZADORES.turno
DROP TABLE LOS_NORMALIZADORES.curso