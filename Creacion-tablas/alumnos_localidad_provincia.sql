CREATE TABLE provincia(
	id_provincia SMALLINT IDENTITY(1,1) PRIMARY KEY,
	nombre_provincia VARCHAR(50)
)

CREATE TABLE localidad(
	id_localidad SMALLINT IDENTITY(1,1) PRIMARY KEY,
	nombre_localidad VARCHAR(50)
)

INSERT INTO localidad (nombre_localidad)
	SELECT DISTINCT Alumno_Localidad FROM gd_esquema.Maestra

INSERT INTO provincia (nombre_provincia)
	SELECT DISTINCT Profesor_Provincia FROM gd_esquema.Maestra

CREATE TABLE alumno(
	legajo_alumno INT PRIMARY KEY,
	dni INT,
	id_provincia SMALLINT REFERENCES provincia(id_provincia),
	id_localidad SMALLINT REFERENCES localidad(id_localidad),
	nombre VARCHAR(50),
	apellido VARCHAR(50),
	fecha_nacimiento DATETIME,
	mail VARCHAR(255),
	direccion VARCHAR(255),
	telefono INT,
)


INSERT INTO alumno (legajo_alumno, dni, id_provincia, id_localidad, nombre, apellido, fecha_nacimiento, mail, direccion, telefono)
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
		INNER JOIN provincia p ON (p.nombre_provincia = Alumno_Provincia)
		INNER JOIN localidad l ON (l.nombre_localidad = Alumno_Localidad)
	WHERE Alumno_Legajo IS NOT NULL