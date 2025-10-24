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

INSERT INTO LOS_NORMALIZADORES.localidad (nombre_localidad)
	SELECT DISTINCT Profesor_Localidad FROM gd_esquema.Maestra
	WHERE Profesor_Localidad NOT IN (SELECT nombre_localidad FROM LOS_NORMALIZADORES.localidad)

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


SELECT * FROM LOS_NORMALIZADORES.provincia
SELECT * FROM LOS_NORMALIZADORES.localidad
SELECT * FROM LOS_NORMALIZADORES.alumno
SELECT * FROM LOS_NORMALIZADORES.profesor