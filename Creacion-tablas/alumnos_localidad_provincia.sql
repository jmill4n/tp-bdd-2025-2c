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


CREATE TABLE LOS_NORMALIZADORES.trabajo_practico(
	id_trabajo_practico INT IDENTITY(1,1) PRIMARY KEY,
	nota TINYINT,
	fecha_evaluacion DATETIME,
	id_curso INT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	legajo_alumno INT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno)
)

INSERT INTO LOS_NORMALIZADORES.trabajo_practico(nota, fecha_evaluacion, id_curso, legajo_alumno)
	SELECT
		Trabajo_Practico_Nota,
		Trabajo_Practico_FechaEvaluacion,
		c.id_curso,
		a.legajo_alumno
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.alumno a ON (a.legajo_alumno = Alumno_Legajo)
	WHERE Trabajo_Practico_Nota IS NOT NULL


CREATE TABLE LOS_NORMALIZADORES.factura(
	id_factura INT PRIMARY KEY,
	fecha_emision DATETIME,
	fecha_vencimiento DATETIME,
	total DECIMAL(38,2),
	legajo_alumno INT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno)
)

INSERT INTO LOS_NORMALIZADORES.factura(id_factura, fecha_emision, fecha_vencimiento, total, legajo_alumno)
	SELECT 
		Factura_numero,
		Factura_FechaEmision,
		Factura_FechaVencimiento,
		Factura_Total,
		a.legajo_alumno
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.alumno a ON (a.legajo_alumno = Alumno_Legajo)
	WHERE Factura_Total IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.medio_pago(
	id_medio_pago INT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(50),
)

INSERT INTO LOS_NORMALIZADORES.medio_pago(descripcion)
	SELECT DISTINCT Pago_MedioPago FROM gd_esquema.Maestra
	WHERE Pago_MedioPago IS NOT NULL


CREATE TABLE LOS_NORMALIZADORES.estado_inscripcion(
	id_estado INT IDENTITY(1,1) PRIMARY KEY,
	estado VARCHAR(20),
)

INSERT INTO LOS_NORMALIZADORES.estado_inscripcion(estado)
	SELECT DISTINCT Inscripcion_Estado FROM gd_esquema.Maestra
	WHERE Inscripcion_Estado IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.inscripcion(
	id_incripcion INT PRIMARY KEY,
	fecha_respuesta DATETIME,
	fecha_inscripcion DATETIME,
	legajo_alumno INT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
	id_curso INT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	id_estado INT REFERENCES LOS_NORMALIZADORES.estado_inscripcion(id_estado)
)
INSERT INTO LOS_NORMALIZADORES.inscripcion(id_incripcion, fecha_respuesta, fecha_inscripcion, legajo_alumno, id_curso, id_estado)
	SELECT DISTINCT
		Inscripcion_Numero,
		Inscripcion_FechaRespuesta,
		Inscripcion_Fecha,
		a.legajo_alumno,
		c.id_curso,
		e.id_estado
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.alumno a ON (a.legajo_alumno = Alumno_Legajo)
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.estado_inscripcion e ON (e.estado = Inscripcion_Estado)
	WHERE Inscripcion_Numero IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.dia(
	id_dia INT IDENTITY(1,1) PRIMARY KEY,
	dia VARCHAR(20)
)

INSERT INTO LOS_NORMALIZADORES.dia(dia)
	SELECT DISTINCT Curso_Dia FROM gd_esquema.Maestra
	WHERE Curso_Dia IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.curso_dia(
	id_curso_dia INT IDENTITY(1,1) PRIMARY KEY,
	id_curso INT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	id_dia INT REFERENCES LOS_NORMALIZADORES.dia(id_dia)
)

INSERT INTO LOS_NORMALIZADORES.curso_dia(id_curso, id_dia)
	SELECT DISTINCT 
		c.id_curso,
		d.id_dia
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.dia d ON (d.dia = Curso_Dia)
	WHERE Curso_Dia IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.pago(
	id_pago INT IDENTITY(1,1) PRIMARY KEY,
	fecha DATETIME,
	importe DECIMAL(18,2),
	MedioPago VARCHAR(50),
	id_factura INT REFERENCES LOS_NORMALIZADORES.factura(id_factura)
)

INSERT INTO LOS_NORMALIZADORES.pago(fecha, importe, MedioPago, id_factura)
	SELECT DISTINCT
		Pago_Fecha,
		Pago_Importe,
		Pago_MedioPago,
		f.id_factura
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.factura f ON (f.id_factura = Factura_numero)
	WHERE Pago_Importe IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.periodo(
	id_periodo INT IDENTITY(1,1) PRIMARY KEY,
	anio BIGINT,
	mes BIGINT
)

INSERT INTO LOS_NORMALIZADORES.periodo(anio, mes)
	SELECT DISTINCT 
	Periodo_Anio, 
	Periodo_Mes 
	FROM gd_esquema.Maestra
	WHERE Periodo_Anio IS NOT NULL AND Periodo_Mes IS NOT NULL


CREATE TABLE LOS_NORMALIZADORES.detalle_factura(
	id_detalle_factura INT IDENTITY(1,1) PRIMARY KEY,
	importe DECIMAL(18,2),
	id_factura INT REFERENCES LOS_NORMALIZADORES.factura(id_factura),
	id_periodo INT REFERENCES LOS_NORMALIZADORES.periodo(id_periodo),
	id_curso INT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

INSERT INTO LOS_NORMALIZADORES.detalle_factura(importe, id_factura, id_periodo, id_curso)
	SELECT DISTINCT
		Detalle_Factura_Importe,
		f.id_factura,
		p.id_periodo,
		c.id_curso
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.factura f ON (f.id_factura = Factura_numero)
		INNER JOIN LOS_NORMALIZADORES.periodo p ON (p.anio = Periodo_Anio AND p.mes = Periodo_Mes)
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
	WHERE Detalle_Factura_Importe IS NOT NULL
----------------------------------------------------------------------------------------------------------
-- BEGIN GRUPO 1

CREATE TABLE LOS_NORMALIZADORES.modulo(
	id_modulo INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(50),
	descripcion VARCHAR(250)
)

INSERT INTO LOS_NORMALIZADORES.modulo(nombre, descripcion)
	SELECT DISTINCT 
		Modulo_Nombre,
		Modulo_Descripcion
	FROM gd_esquema.Maestra
	WHERE Modulo_Nombre IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.modulo_por_curso(
	id_modulo_curso INT IDENTITY(1,1) PRIMARY KEY,
	id_modulo INT REFERENCES LOS_NORMALIZADORES.modulo(id_modulo),
	id_curso INT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

INSERT INTO LOS_NORMALIZADORES.modulo_por_curso(id_modulo, id_curso)
	SELECT DISTINCT 
		m.id_modulo,
		c.id_curso
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.modulo m ON (m.nombre = Modulo_Nombre)
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
	WHERE Modulo_Nombre IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.evaluacion(
	id_evaluacion INT IDENTITY(1,1) PRIMARY KEY,
	id_modulo_curso INT REFERENCES LOS_NORMALIZADORES.modulo_por_curso(id_modulo_curso),
	fecha_evaluacion DATETIME
)

CREATE TABLE LOS_NORMALIZADORES.evaluacion(
    id_evaluacion INT IDENTITY(1,1) PRIMARY KEY,
    id_modulo_curso INT REFERENCES LOS_NORMALIZADORES.modulo_por_curso(id_modulo_curso),
    fecha_evaluacion DATETIME
)

INSERT INTO LOS_NORMALIZADORES.evaluacion(id_modulo_curso, fecha_evaluacion)
    SELECT DISTINCT 
        mc.id_modulo_curso,
        Evaluacion_Curso_fechaEvaluacion
    FROM gd_esquema.Maestra
        INNER JOIN LOS_NORMALIZADORES.modulo_por_curso mc ON (mc.id_curso = Curso_Codigo)
        INNER JOIN LOS_NORMALIZADORES.modulo m ON (m.nombre = Modulo_Nombre AND m.id_modulo = mc.id_modulo)
    WHERE Evaluacion_Curso_fechaEvaluacion IS NOT NULL AND Modulo_Nombre IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.evaluacion_por_alumno(
    id_evaluacion INT REFERENCES LOS_NORMALIZADORES.evaluacion(id_evaluacion),
    legajo_alumno INT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
    nota_evaluacion TINYINT,
    presente BIT,
    instancia TINYINT,
    PRIMARY KEY (id_evaluacion, legajo_alumno)
)

INSERT INTO LOS_NORMALIZADORES.evaluacion_por_alumno(legajo_alumno, id_evaluacion, nota_evaluacion, presente, instancia)
    SELECT 
    DISTINCT a.legajo_alumno,
        e.id_evaluacion,
        Evaluacion_Curso_Nota,
        Evaluacion_Curso_Presente,
        Evaluacion_Curso_Instancia
    FROM gd_esquema.Maestra
        INNER JOIN LOS_NORMALIZADORES.evaluacion e ON (e.fecha_evaluacion = Evaluacion_Curso_fechaEvaluacion)
        INNER JOIN LOS_NORMALIZADORES.modulo_por_curso mc ON (mc.id_curso = Curso_Codigo AND e.id_modulo_curso = mc.id_modulo_curso)
        INNER JOIN LOS_NORMALIZADORES.modulo m ON (m.nombre = Modulo_Nombre  AND m.id_modulo = mc.id_modulo)
        INNER JOIN LOS_NORMALIZADORES.alumno a ON (a.legajo_alumno = Alumno_Legajo)
    WHERE Evaluacion_Curso_Presente IS NOT NULL
-- END GRUPO 1


-- GRUPO 2
CREATE TABLE LOS_NORMALIZADORES.encuesta(
	id_encuesta INT IDENTITY(1,1) PRIMARY KEY,
	fecha_registro DATETIME,
	observacion VARCHAR(250),
	id_curso INT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
)

INSERT INTO LOS_NORMALIZADORES.encuesta(fecha_registro, observacion, id_curso)
	SELECT DISTINCT 
		Encuesta_FechaRegistro,
		Encuesta_Observacion,
		c.id_curso
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
	WHERE Encuesta_FechaRegistro IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.pregunta(
	id_pregunta INT IDENTITY(1,1) PRIMARY KEY,
	pregunta VARCHAR(250)
)

INSERT INTO LOS_NORMALIZADORES.pregunta(pregunta)
	SELECT DISTINCT 
		Encuesta_Pregunta1
	FROM gd_esquema.Maestra
	WHERE Encuesta_Pregunta1 IS NOT NULL

	INSERT INTO LOS_NORMALIZADORES.pregunta(pregunta)
	SELECT DISTINCT 
		Encuesta_Pregunta2
	FROM gd_esquema.Maestra
	WHERE Encuesta_Pregunta2 IS NOT NULL

	INSERT INTO LOS_NORMALIZADORES.pregunta(pregunta)
	SELECT DISTINCT 
		Encuesta_Pregunta3
	FROM gd_esquema.Maestra
	WHERE Encuesta_Pregunta3 IS NOT NULL

	INSERT INTO LOS_NORMALIZADORES.pregunta(pregunta)
	SELECT DISTINCT 
		Encuesta_Pregunta4
	FROM gd_esquema.Maestra
	WHERE Encuesta_Pregunta4 IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.detalle_encuesta(
	id_detalle INT IDENTITY(1,1) PRIMARY KEY,
	id_encuesta INT REFERENCES LOS_NORMALIZADORES.encuesta(id_encuesta),
	id_pregunta INT REFERENCES LOS_NORMALIZADORES.pregunta(id_pregunta),
	respuesta TINYINT
)

INSERT INTO LOS_NORMALIZADORES.detalle_encuesta(id_encuesta, id_pregunta, respuesta)
	SELECT DISTINCT 
		e.id_encuesta,
		p.id_pregunta,
		Encuesta_Nota1
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.encuesta e ON (e.fecha_registro = Encuesta_FechaRegistro AND e.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.pregunta p ON (p.pregunta = Encuesta_Pregunta1)

INSERT INTO LOS_NORMALIZADORES.detalle_encuesta(id_encuesta, id_pregunta, respuesta)
	SELECT DISTINCT 
		e.id_encuesta,
		p.id_pregunta,
		Encuesta_Nota2
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.encuesta e ON (e.fecha_registro = Encuesta_FechaRegistro AND e.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.pregunta p ON (p.pregunta = Encuesta_Pregunta2)

INSERT INTO LOS_NORMALIZADORES.detalle_encuesta(id_encuesta, id_pregunta, respuesta)
	SELECT DISTINCT 
		e.id_encuesta,
		p.id_pregunta,
		Encuesta_Nota3
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.encuesta e ON (e.fecha_registro = Encuesta_FechaRegistro AND e.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.pregunta p ON (p.pregunta = Encuesta_Pregunta3)

INSERT INTO LOS_NORMALIZADORES.detalle_encuesta(id_encuesta, id_pregunta, respuesta)
	SELECT DISTINCT 
		e.id_encuesta,
		p.id_pregunta,
		Encuesta_Nota4
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.encuesta e ON (e.fecha_registro = Encuesta_FechaRegistro AND e.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.pregunta p ON (p.pregunta = Encuesta_Pregunta4)

-- GRUPO 2

--GRUPO 3 
CREATE TABLE LOS_NORMALIZADORES.examen_final(
	id_examen_final INT IDENTITY(1,1) PRIMARY KEY,
	fecha DATETIME,
	hora TIME, 
	descripcion VARCHAR(255),
	id_curso INT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

INSERT INTO LOS_NORMALIZADORES.examen_final(fecha, hora, descripcion, id_curso)
	SELECT DISTINCT
		Examen_Final_Fecha,
		Examen_Final_Hora,
		Examen_Final_Descripcion,
		c.id_curso
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
	WHERE Examen_Final_Fecha IS NOT NULL

CREATE TABLE LOS_NORMALIZADORES.inscripcion_final(
	id_inscripcion_final BIGINT PRIMARY KEY,
	fecha DATETIME,
	legajo_alumno INT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
	id_examen_final INT REFERENCES LOS_NORMALIZADORES.examen_final(id_examen_final)
)

INSERT INTO LOS_NORMALIZADORES.inscripcion_final(id_inscripcion_final, fecha, legajo_alumno, id_examen_final)
	SELECT DISTINCT
		Inscripcion_Final_Nro,
		Inscripcion_Final_Fecha,
		a.legajo_alumno,
		ef.id_examen_final
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.alumno a ON (a.legajo_alumno = Alumno_Legajo)
		INNER JOIN LOS_NORMALIZADORES.examen_final ef ON (ef.id_curso = Curso_Codigo)
	WHERE Inscripcion_Final_Nro IS NOT NULL
	
CREATE TABLE LOS_NORMALIZADORES.evaluacion_final(
	id_evaluacion_final INT IDENTITY(1,1) PRIMARY KEY,
	nota TINYINT,
	presente BIT,
	id_profesor INT REFERENCES LOS_NORMALIZADORES.profesor(id_profesor),
	id_inscripcion_final INT REFERENCES LOS_NORMALIZADORES.inscripcion_final(id_inscripcion_final)
)

INSERT INTO LOS_NORMALIZADORES.evaluacion_final(nota, presente, id_profesor, id_inscripcion_final)
	SELECT
		Evaluacion_Final_Nota,
		Evaluacion_Final_Presente,
		p.id_profesor,
		ifinal.id_inscripcion_final
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.profesor p ON p.nombre = Profesor_nombre
		INNER JOIN LOS_NORMALIZADORES.inscripcion_final ifinal ON (ifinal.legajo_alumno = Alumno_Legajo AND ifinal.fecha)
		INNER JOIN LOS_NORMALIZADORES.examen_final ef ON (Examen_Final_Fecha = ef.fecha AND Examen_Final_Hora = ef.hora AND Examen_Final_Descripcion = ef.descripcion AND ifinal.id_examen_final = ef.id_examen_final)
	WHERE Evaluacion_Final_Presente IS NOT NULL

------------------------------------------------------------------------------------------------------

SELECT * FROM LOS_NORMALIZADORES.provincia
SELECT * FROM LOS_NORMALIZADORES.localidad
SELECT * FROM LOS_NORMALIZADORES.alumno
SELECT * FROM LOS_NORMALIZADORES.profesor
SELECT * FROM LOS_NORMALIZADORES.categoria
SELECT * FROM LOS_NORMALIZADORES.institucion
SELECT * FROM LOS_NORMALIZADORES.sede
SELECT * FROM LOS_NORMALIZADORES.turno
SELECT * FROM LOS_NORMALIZADORES.curso
SELECT * FROM LOS_NORMALIZADORES.factura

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
SELECT * FROM LOS_NORMALIZADORES.factura