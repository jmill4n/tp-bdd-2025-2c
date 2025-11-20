-------------------------------------------
-- BORRAR TODO EL ESQUEMA OLTP LOS_NORMALIZADORES
-------------------------------------------

-- 1) TRIGGERS
IF OBJECT_ID('LOS_NORMALIZADORES.trg_ActualizarTotalFactura', 'TR') IS NOT NULL
    DROP TRIGGER LOS_NORMALIZADORES.trg_ActualizarTotalFactura;
GO

-- 2) STORED PROCEDURES DE MIGRACIÓN
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_PROVINCIA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_PROVINCIA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_LOCALIDAD', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_LOCALIDAD;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_ALUMNO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_ALUMNO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_PROFESOR', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_PROFESOR;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_CATEGORIA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_CATEGORIA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_INSTITUCION', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_INSTITUCION;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_SEDE', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_SEDE;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_TURNO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_TURNO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_CURSO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_CURSO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_TRABAJO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_TRABAJO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_FACTURA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_FACTURA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_MEDIO_DE_PAGO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_MEDIO_DE_PAGO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_ESTADO_INSCRIPCION', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_ESTADO_INSCRIPCION;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_INSCRIPCION', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_INSCRIPCION;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_DIA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_DIA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_CURSO_DIA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_CURSO_DIA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_PAGO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_PAGO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_PERIODO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_PERIODO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_DETALLE_FACTURA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_DETALLE_FACTURA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_MODULO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_MODULO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_MODULO_POR_CURSO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_MODULO_POR_CURSO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_EVALUACION', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_EVALUACION;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_EVALUACION_POR_ALUMNO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_EVALUACION_POR_ALUMNO;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_ENCUESTA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_ENCUESTA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_PREGUNTA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_PREGUNTA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_DETALLE_ENCUESTA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_DETALLE_ENCUESTA;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_EXAMEN_FINAL', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_EXAMEN_FINAL;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_INSCRIPCION_FINAL', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_INSCRIPCION_FINAL;
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_EVALUACION_FINAL', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_EVALUACION_FINAL;
GO

-- 3) TABLAS (ordenadas para respetar FKs: primero hijas, luego padres)

IF OBJECT_ID('LOS_NORMALIZADORES.evaluacion_final', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.evaluacion_final;

IF OBJECT_ID('LOS_NORMALIZADORES.inscripcion_final', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.inscripcion_final;

IF OBJECT_ID('LOS_NORMALIZADORES.examen_final', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.examen_final;

IF OBJECT_ID('LOS_NORMALIZADORES.detalle_encuesta', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.detalle_encuesta;

IF OBJECT_ID('LOS_NORMALIZADORES.encuesta', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.encuesta;

IF OBJECT_ID('LOS_NORMALIZADORES.evaluacion_por_alumno', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.evaluacion_por_alumno;

IF OBJECT_ID('LOS_NORMALIZADORES.evaluacion', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.evaluacion;

IF OBJECT_ID('LOS_NORMALIZADORES.modulo_por_curso', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.modulo_por_curso;

IF OBJECT_ID('LOS_NORMALIZADORES.detalle_factura', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.detalle_factura;

IF OBJECT_ID('LOS_NORMALIZADORES.pago', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.pago;

IF OBJECT_ID('LOS_NORMALIZADORES.curso_dia', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.curso_dia;

IF OBJECT_ID('LOS_NORMALIZADORES.inscripcion', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.inscripcion;

IF OBJECT_ID('LOS_NORMALIZADORES.trabajo_practico', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.trabajo_practico;

IF OBJECT_ID('LOS_NORMALIZADORES.factura', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.factura;

IF OBJECT_ID('LOS_NORMALIZADORES.curso', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.curso;

IF OBJECT_ID('LOS_NORMALIZADORES.turno', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.turno;

IF OBJECT_ID('LOS_NORMALIZADORES.modulo', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.modulo;

IF OBJECT_ID('LOS_NORMALIZADORES.pregunta', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.pregunta;

IF OBJECT_ID('LOS_NORMALIZADORES.periodo', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.periodo;

IF OBJECT_ID('LOS_NORMALIZADORES.sede', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.sede;

IF OBJECT_ID('LOS_NORMALIZADORES.alumno', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.alumno;

IF OBJECT_ID('LOS_NORMALIZADORES.profesor', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.profesor;

IF OBJECT_ID('LOS_NORMALIZADORES.categoria', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.categoria;

IF OBJECT_ID('LOS_NORMALIZADORES.medio_de_pago', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.medio_de_pago;

IF OBJECT_ID('LOS_NORMALIZADORES.estado_inscripcion', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.estado_inscripcion;

IF OBJECT_ID('LOS_NORMALIZADORES.dia', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.dia;

IF OBJECT_ID('LOS_NORMALIZADORES.institucion', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.institucion;

IF OBJECT_ID('LOS_NORMALIZADORES.provincia', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.provincia;

IF OBJECT_ID('LOS_NORMALIZADORES.localidad', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.localidad;
GO

-- 4) OPCIONAL: BORRAR EL SCHEMA (si querés recrearlo con CREATE SCHEMA)
IF EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'LOS_NORMALIZADORES')
    DROP SCHEMA LOS_NORMALIZADORES;
GO

PRINT 'Se eliminaron todos los objetos OLTP del esquema LOS_NORMALIZADORES.';

--
CREATE SCHEMA LOS_NORMALIZADORES;
GO

-- Creacion de Tablas

CREATE TABLE LOS_NORMALIZADORES.provincia(
	id_provincia BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre_provincia NVARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.localidad(
	id_localidad BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre_localidad NVARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.alumno(
	legajo_alumno BIGINT PRIMARY KEY,
	dni BIGINT NOT NULL UNIQUE,
	id_provincia BIGINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad BIGINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad), 
	nombre VARCHAR(255) NOT NULL,
	apellido VARCHAR(255) NOT NULL,
	fecha_nacimiento DATETIME2 NOT NULL,
	mail VARCHAR(255) NOT NULL,
	direccion VARCHAR(255) NOT NULL,
	telefono VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.profesor(
	id_profesor BIGINT IDENTITY(1,1) PRIMARY KEY,
	dni NVARCHAR(255) NOT NULL UNIQUE,
	id_provincia BIGINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad BIGINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre NVARCHAR(255) NOT NULL,
	apellido NVARCHAR(255) NOT NULL,
	fecha_nacimiento DATETIME2 NOT NULL,
	mail NVARCHAR(255) NOT NULL,
	direccion NVARCHAR(255) NOT NULL,
	telefono NVARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.categoria(
	id_categoria BIGINT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.institucion(
	id_institucion BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre NVARCHAR(255) NOT NULL,
	razon_social NVARCHAR(255) NOT NULL,
	cuit NVARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.sede(
	id_sede BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_provincia BIGINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad BIGINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre NVARCHAR(255) NOT NULL,
	direccion NVARCHAR(255) NOT NULL,
	telefono NVARCHAR(255),
	mail NVARCHAR(255) NOT NULL,
	id_institucion BIGINT REFERENCES LOS_NORMALIZADORES.institucion(id_institucion)
)

CREATE TABLE LOS_NORMALIZADORES.turno(
	id_turno BIGINT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.curso(
	id_curso BIGINT PRIMARY KEY,
	nombre VARCHAR(255) NOT NULL,
	descripcion VARCHAR(255),
	fecha_inicio DATETIME2 NOT NULL,
	fecha_fin DATETIME2 NOT NULL,
	duracion_meses BIGINT NOT NULL,
	precio_mensual DECIMAL(38,2),
	id_profesor BIGINT REFERENCES LOS_NORMALIZADORES.profesor(id_profesor),
	id_categoria BIGINT REFERENCES LOS_NORMALIZADORES.categoria(id_categoria),
	id_sede BIGINT REFERENCES LOS_NORMALIZADORES.sede(id_sede),
	id_turno BIGINT REFERENCES LOS_NORMALIZADORES.turno(id_turno)
)

CREATE TABLE LOS_NORMALIZADORES.trabajo_practico(
	id_trabajo_practico BIGINT IDENTITY(1,1) PRIMARY KEY,
	nota BIGINT,
	fecha_evaluacion DATETIME2,
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno)
)

CREATE TABLE LOS_NORMALIZADORES.factura(
	id_factura BIGINT PRIMARY KEY,
	fecha_emision DATETIME2 NOT NULL,
	fecha_vencimiento DATETIME2 NOT NULL,
	total DECIMAL(18,2) NOT NULL CHECK(total >= 0),
	legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno)
)

CREATE TABLE LOS_NORMALIZADORES.medio_de_pago(
	id_medio_de_pago BIGINT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.estado_inscripcion(
	id_estado BIGINT IDENTITY(1,1) PRIMARY KEY,
	estado VARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.inscripcion(
	id_incripcion BIGINT PRIMARY KEY,
	fecha_respuesta DATETIME2 ,
	fecha_inscripcion DATETIME2 NOT NULL,
	legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	id_estado BIGINT REFERENCES LOS_NORMALIZADORES.estado_inscripcion(id_estado)
)

CREATE TABLE LOS_NORMALIZADORES.dia(
	id_dia BIGINT IDENTITY(1,1) PRIMARY KEY,
	dia VARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.curso_dia(
	id_curso_dia BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	id_dia BIGINT REFERENCES LOS_NORMALIZADORES.dia(id_dia)
)

CREATE TABLE LOS_NORMALIZADORES.pago(
	id_pago BIGINT IDENTITY(1,1) PRIMARY KEY,
	fecha DATETIME2 NOT NULL,
	importe DECIMAL(18,2) NOT NULL CHECK(importe >= 0),
	id_medio_de_pago BIGINT NOT NULL REFERENCES LOS_NORMALIZADORES.medio_de_pago(id_medio_de_pago),
	id_factura BIGINT REFERENCES LOS_NORMALIZADORES.factura(id_factura)
)

CREATE TABLE LOS_NORMALIZADORES.periodo(
	id_periodo BIGINT IDENTITY(1,1) PRIMARY KEY,
	anio BIGINT NOT NULL,
	mes BIGINT NOT NULL
)

CREATE TABLE LOS_NORMALIZADORES.detalle_factura(
	id_detalle_factura BIGINT IDENTITY(1,1) PRIMARY KEY,
	importe DECIMAL(18,2) NOT NULL CHECK(importe >= 0),
	id_factura BIGINT REFERENCES LOS_NORMALIZADORES.factura(id_factura),
	id_periodo BIGINT REFERENCES LOS_NORMALIZADORES.periodo(id_periodo),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.modulo(
	id_modulo BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(255) NOT NULL,
	descripcion VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.modulo_por_curso(
	id_modulo_curso BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_modulo BIGINT REFERENCES LOS_NORMALIZADORES.modulo(id_modulo),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.evaluacion(
	id_evaluacion BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_modulo_curso BIGINT REFERENCES LOS_NORMALIZADORES.modulo_por_curso(id_modulo_curso),
	fecha_evaluacion DATETIME2
)

CREATE TABLE LOS_NORMALIZADORES.evaluacion_por_alumno(
    id_evaluacion BIGINT REFERENCES LOS_NORMALIZADORES.evaluacion(id_evaluacion),
    legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
    nota_evaluacion BIGINT,
    presente BIT NOT NULL,
    instancia BIGINT NOT NULL,
    PRIMARY KEY (id_evaluacion, legajo_alumno)
)

CREATE TABLE LOS_NORMALIZADORES.encuesta(
	id_encuesta BIGINT IDENTITY(1,1) PRIMARY KEY,
	fecha_registro DATETIME2 NOT NULL,
	observacion VARCHAR(255),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.pregunta(
	id_pregunta BIGINT IDENTITY(1,1) PRIMARY KEY,
	pregunta VARCHAR(255) NOT NULL
)

CREATE TABLE LOS_NORMALIZADORES.detalle_encuesta(
	id_detalle BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_encuesta BIGINT REFERENCES LOS_NORMALIZADORES.encuesta(id_encuesta),
	id_pregunta BIGINT REFERENCES LOS_NORMALIZADORES.pregunta(id_pregunta),
	respuesta BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.examen_final(
	id_examen_final BIGINT IDENTITY(1,1) PRIMARY KEY,
	fecha DATETIME2 NOT NULL,
	hora VARCHAR(255) NOT NULL, 
	descripcion VARCHAR(255),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.inscripcion_final(
	id_inscripcion_final BIGINT PRIMARY KEY,
	fecha DATETIME2 NOT NULL,
	legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
	id_examen_final BIGINT REFERENCES LOS_NORMALIZADORES.examen_final(id_examen_final)
)
	
CREATE TABLE LOS_NORMALIZADORES.evaluacion_final(
	id_evaluacion_final BIGINT IDENTITY(1,1) PRIMARY KEY,
	nota BIGINT,
	presente BIT NOT NULL,
	id_profesor BIGINT REFERENCES LOS_NORMALIZADORES.profesor(id_profesor),
	id_inscripcion_final BIGINT REFERENCES LOS_NORMALIZADORES.inscripcion_final(id_inscripcion_final)
)

-- Creacion de Indices

CREATE INDEX idx_provincia_nombre 
ON LOS_NORMALIZADORES.provincia (nombre_provincia);
GO

CREATE INDEX idx_localidad_nombre 
ON LOS_NORMALIZADORES.localidad (nombre_localidad);
GO

CREATE INDEX idx_profesor_nombre
ON LOS_NORMALIZADORES.profesor (nombre);
GO

CREATE INDEX idx_periodo_anio_mes
ON LOS_NORMALIZADORES.periodo(anio, mes);
GO

CREATE INDEX idx_categoria_descripcion 
ON LOS_NORMALIZADORES.categoria (descripcion);
GO

-- Creacion de Stored Procedures para migracion de datos 

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_PROVINCIA
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.provincia (nombre_provincia)
    SELECT DISTINCT Alumno_Provincia 
    FROM gd_esquema.Maestra
    WHERE Alumno_Provincia IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_LOCALIDAD
AS
BEGIN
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
END
GO


CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_ALUMNO
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_PROFESOR
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_CATEGORIA
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.categoria (descripcion)
	SELECT DISTINCT Curso_Categoria FROM gd_esquema.Maestra
	WHERE Curso_Categoria IS NOT NULL
END 
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_INSTITUCION
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.institucion( nombre, razon_social, cuit)
	SELECT DISTINCT Institucion_Nombre, Institucion_RazonSocial, Institucion_Cuit FROM gd_esquema.Maestra
	WHERE Institucion_Nombre IS NOT NULL 
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_SEDE
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.sede(id_provincia, id_localidad, nombre, direccion, telefono, mail, id_institucion)
	SELECT DISTINCT p.id_provincia, l.id_localidad, Sede_Nombre, Sede_Direccion, Sede_Telefono, Sede_Mail, i.id_institucion
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.provincia p ON (Sede_Localidad = p.nombre_provincia)
		INNER JOIN LOS_NORMALIZADORES.localidad l ON (Sede_Provincia = l.nombre_localidad)
		INNER JOIN LOS_NORMALIZADORES.institucion i ON (Institucion_Nombre = i.nombre)
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_TURNO
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.turno(descripcion)
	SELECT DISTINCT Curso_Turno FROM gd_esquema.Maestra
	WHERE Curso_Turno IS NOT NULL
END
GO


CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_CURSO
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_TRABAJO
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_FACTURA
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.factura(id_factura, fecha_emision, fecha_vencimiento, total, legajo_alumno)
	SELECT DISTINCT
		Factura_numero,
		Factura_FechaEmision,
		Factura_FechaVencimiento,
		Factura_Total,
		a.legajo_alumno
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.alumno a ON (a.legajo_alumno = Alumno_Legajo)
	WHERE Factura_Total IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_MEDIO_DE_PAGO
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.medio_de_pago(descripcion)
	SELECT DISTINCT Pago_MedioPago FROM gd_esquema.Maestra
	WHERE Pago_MedioPago IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_ESTADO_INSCRIPCION
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.estado_inscripcion(estado)
	SELECT DISTINCT Inscripcion_Estado FROM gd_esquema.Maestra
	WHERE Inscripcion_Estado IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_INSCRIPCION
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_DIA 
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.dia(dia)
	SELECT DISTINCT Curso_Dia FROM gd_esquema.Maestra
	WHERE Curso_Dia IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_CURSO_DIA
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.curso_dia(id_curso, id_dia)
	SELECT DISTINCT 
		c.id_curso,
		d.id_dia
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
		INNER JOIN LOS_NORMALIZADORES.dia d ON (d.dia = Curso_Dia)
	WHERE Curso_Dia IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_PAGO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.pago(fecha, importe, id_medio_de_pago, id_factura)
        SELECT DISTINCT
            Pago_Fecha,
            Pago_Importe,
            mp.id_medio_de_pago,
            f.id_factura
        FROM gd_esquema.Maestra
            INNER JOIN LOS_NORMALIZADORES.factura f ON (f.id_factura = Factura_numero)
			INNER JOIN LOS_NORMALIZADORES.medio_de_pago mp ON (mp.descripcion = Pago_MedioPago)
        WHERE Pago_Importe IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_PERIODO
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.periodo(anio, mes)
	SELECT DISTINCT 
	Periodo_Anio, 
	Periodo_Mes 
	FROM gd_esquema.Maestra
	WHERE Periodo_Anio IS NOT NULL AND Periodo_Mes IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_DETALLE_FACTURA
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_MODULO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.modulo(nombre, descripcion)
        SELECT DISTINCT 
            Modulo_Nombre,
            Modulo_Descripcion
        FROM gd_esquema.Maestra
        WHERE Modulo_Nombre IS NOT NULL
END
GO


CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_MODULO_POR_CURSO
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.modulo_por_curso(id_modulo, id_curso)
	SELECT DISTINCT 
		m.id_modulo,
		c.id_curso
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.modulo m ON (m.nombre = Modulo_Nombre)
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
	WHERE Modulo_Nombre IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_EVALUACION
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.evaluacion(id_modulo_curso, fecha_evaluacion)
        SELECT DISTINCT 
            mc.id_modulo_curso,
            Evaluacion_Curso_fechaEvaluacion
        FROM gd_esquema.Maestra
            INNER JOIN LOS_NORMALIZADORES.modulo_por_curso mc ON (mc.id_curso = Curso_Codigo)
            INNER JOIN LOS_NORMALIZADORES.modulo m ON (m.nombre = Modulo_Nombre AND m.id_modulo = mc.id_modulo)
        WHERE Evaluacion_Curso_fechaEvaluacion IS NOT NULL AND Modulo_Nombre IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_EVALUACION_POR_ALUMNO
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_ENCUESTA
AS
BEGIN 
    INSERT INTO LOS_NORMALIZADORES.encuesta(fecha_registro, observacion, id_curso)
        SELECT DISTINCT 
            Encuesta_FechaRegistro,
            Encuesta_Observacion,
            c.id_curso
        FROM gd_esquema.Maestra
            INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
        WHERE Encuesta_FechaRegistro IS NOT NULL
END
GO


CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_PREGUNTA 
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_DETALLE_ENCUESTA
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_EXAMEN_FINAL
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.examen_final(fecha, hora, descripcion, id_curso)
	SELECT DISTINCT
		Examen_Final_Fecha,
		Examen_Final_Hora,
		Examen_Final_Descripcion,
		c.id_curso
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.curso c ON (c.id_curso = Curso_Codigo)
	WHERE Examen_Final_Fecha IS NOT NULL
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_INSCRIPCION_FINAL
AS
BEGIN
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
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_EVALUACION_FINAL
AS
BEGIN
	INSERT INTO LOS_NORMALIZADORES.evaluacion_final(nota, presente, id_profesor, id_inscripcion_final)
	SELECT
		Evaluacion_Final_Nota,
		Evaluacion_Final_Presente,
		p.id_profesor,
		ifinal.id_inscripcion_final
	FROM gd_esquema.Maestra
		INNER JOIN LOS_NORMALIZADORES.profesor p ON p.nombre = Profesor_nombre
		INNER JOIN LOS_NORMALIZADORES.inscripcion_final ifinal ON (ifinal.legajo_alumno = Alumno_Legajo)
		INNER JOIN LOS_NORMALIZADORES.examen_final ef ON (Examen_Final_Fecha = ef.fecha AND Examen_Final_Hora = ef.hora AND Examen_Final_Descripcion = ef.descripcion AND ifinal.id_examen_final = ef.id_examen_final)
	WHERE Evaluacion_Final_Presente IS NOT NULL
END
GO

-- Creacion de Triggers

CREATE OR ALTER TRIGGER LOS_NORMALIZADORES.trg_ActualizarTotalFactura
ON LOS_NORMALIZADORES.detalle_factura
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    UPDATE f
    SET f.total = COALESCE((
            SELECT SUM(COALESCE(df.importe, 0))
            FROM LOS_NORMALIZADORES.detalle_factura df
            WHERE df.id_factura = f.id_factura
        ), 0)
    FROM LOS_NORMALIZADORES.factura f
    WHERE f.id_factura IN (
        SELECT id_factura FROM inserted WHERE id_factura IS NOT NULL
    )
    OR f.id_factura IN (
        SELECT id_factura FROM deleted WHERE id_factura IS NOT NULL
    );
END
GO

-- Ejecucion de los Stored Procedures para migracion de datos

EXEC LOS_NORMALIZADORES.MIGRACION_PROVINCIA
EXEC LOS_NORMALIZADORES.MIGRACION_LOCALIDAD
EXEC LOS_NORMALIZADORES.MIGRACION_ALUMNO
EXEC LOS_NORMALIZADORES.MIGRACION_PROFESOR
EXEC LOS_NORMALIZADORES.MIGRACION_CATEGORIA
EXEC LOS_NORMALIZADORES.MIGRACION_INSTITUCION
EXEC LOS_NORMALIZADORES.MIGRACION_SEDE
EXEC LOS_NORMALIZADORES.MIGRACION_TURNO
EXEC LOS_NORMALIZADORES.MIGRACION_CURSO
EXEC LOS_NORMALIZADORES.MIGRACION_TRABAJO
EXEC LOS_NORMALIZADORES.MIGRACION_FACTURA
EXEC LOS_NORMALIZADORES.MIGRACION_MEDIO_DE_PAGO
EXEC LOS_NORMALIZADORES.MIGRACION_ESTADO_INSCRIPCION
EXEC LOS_NORMALIZADORES.MIGRACION_INSCRIPCION
EXEC LOS_NORMALIZADORES.MIGRACION_DIA
EXEC LOS_NORMALIZADORES.MIGRACION_CURSO_DIA
EXEC LOS_NORMALIZADORES.MIGRACION_PAGO
EXEC LOS_NORMALIZADORES.MIGRACION_PERIODO
EXEC LOS_NORMALIZADORES.MIGRACION_DETALLE_FACTURA
EXEC LOS_NORMALIZADORES.MIGRACION_MODULO
EXEC LOS_NORMALIZADORES.MIGRACION_MODULO_POR_CURSO
EXEC LOS_NORMALIZADORES.MIGRACION_EVALUACION
EXEC LOS_NORMALIZADORES.MIGRACION_EVALUACION_POR_ALUMNO
EXEC LOS_NORMALIZADORES.MIGRACION_ENCUESTA
EXEC LOS_NORMALIZADORES.MIGRACION_PREGUNTA
EXEC LOS_NORMALIZADORES.MIGRACION_DETALLE_ENCUESTA
EXEC LOS_NORMALIZADORES.MIGRACION_EXAMEN_FINAL
EXEC LOS_NORMALIZADORES.MIGRACION_INSCRIPCION_FINAL
EXEC LOS_NORMALIZADORES.MIGRACION_EVALUACION_FINAL