SELECT * FROM gd_esquema.Maestra

CREATE SCHEMA LOS_NORMALIZADORES;

CREATE TABLE LOS_NORMALIZADORES.provincia(
	id_provincia BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre_provincia NVARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.localidad(
	id_localidad BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre_localidad NVARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.alumno(
	legajo_alumno BIGINT PRIMARY KEY,
	dni BIGINT,
	id_provincia BIGINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad BIGINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre VARCHAR(255),
	apellido VARCHAR(255),
	fecha_nacimiento DATETIME2,
	mail VARCHAR(255),
	direccion VARCHAR(255),
	telefono VARCHAR(255),
)

CREATE TABLE LOS_NORMALIZADORES.profesor(
	id_profesor BIGINT IDENTITY(1,1) PRIMARY KEY,
	dni NVARCHAR(255),
	id_provincia BIGINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad BIGINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre NVARCHAR(255),
	apellido NVARCHAR(255),
	fecha_nacimiento DATETIME2,
	mail NVARCHAR(255),
	direccion NVARCHAR(255),
	telefono NVARCHAR(255),
)

CREATE TABLE LOS_NORMALIZADORES.categoria(
	id_categoria BIGINT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.institucion(
	id_institucion BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre NVARCHAR(255),
	razon_social NVARCHAR(255),
	cuit NVARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.sede(
	id_sede BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_provincia BIGINT REFERENCES LOS_NORMALIZADORES.provincia(id_provincia),
	id_localidad BIGINT REFERENCES LOS_NORMALIZADORES.localidad(id_localidad),
	nombre NVARCHAR(255),
	direccion NVARCHAR(255),
	telefono NVARCHAR(255),
	mail NVARCHAR(255),
	id_institucion BIGINT REFERENCES LOS_NORMALIZADORES.institucion(id_institucion)
)

CREATE TABLE LOS_NORMALIZADORES.turno(
	id_turno BIGINT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.curso(
	id_curso BIGINT PRIMARY KEY,
	nombre VARCHAR(255),
	descripcion VARCHAR(255),
	fecha_inicio DATETIME2,
	fecha_fin DATETIME2,
	duracion_meses BIGINT,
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
	fecha_emision DATETIME2,
	fecha_vencimiento DATETIME2,
	total DECIMAL(18,2),
	legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno)
)

CREATE TABLE LOS_NORMALIZADORES.medio_pago(
	id_medio_pago BIGINT IDENTITY(1,1) PRIMARY KEY,
	descripcion VARCHAR(255),
)

CREATE TABLE LOS_NORMALIZADORES.estado_inscripcion(
	id_estado BIGINT IDENTITY(1,1) PRIMARY KEY,
	estado VARCHAR(255),
)

CREATE TABLE LOS_NORMALIZADORES.inscripcion(
	id_incripcion BIGINT PRIMARY KEY,
	fecha_respuesta DATETIME2,
	fecha_inscripcion DATETIME2,
	legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	id_estado BIGINT REFERENCES LOS_NORMALIZADORES.estado_inscripcion(id_estado)
)

CREATE TABLE LOS_NORMALIZADORES.dia(
	id_dia BIGINT IDENTITY(1,1) PRIMARY KEY,
	dia VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.curso_dia(
	id_curso_dia BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
	id_dia BIGINT REFERENCES LOS_NORMALIZADORES.dia(id_dia)
)

CREATE TABLE LOS_NORMALIZADORES.pago(
	id_pago BIGINT IDENTITY(1,1) PRIMARY KEY,
	fecha DATETIME2,
	importe DECIMAL(18,2),
	MedioPago VARCHAR(255),
	id_factura BIGINT REFERENCES LOS_NORMALIZADORES.factura(id_factura)
)

CREATE TABLE LOS_NORMALIZADORES.periodo(
	id_periodo BIGINT IDENTITY(1,1) PRIMARY KEY,
	anio BIGINT,
	mes BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.detalle_factura(
	id_detalle_factura BIGINT IDENTITY(1,1) PRIMARY KEY,
	importe DECIMAL(18,2),
	id_factura BIGINT REFERENCES LOS_NORMALIZADORES.factura(id_factura),
	id_periodo BIGINT REFERENCES LOS_NORMALIZADORES.periodo(id_periodo),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.modulo(
	id_modulo BIGINT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(255),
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
    presente BIT,
    instancia BIGINT,
    PRIMARY KEY (id_evaluacion, legajo_alumno)
)

CREATE TABLE LOS_NORMALIZADORES.encuesta(
	id_encuesta BIGINT IDENTITY(1,1) PRIMARY KEY,
	fecha_registro DATETIME2,
	observacion VARCHAR(255),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso),
)

CREATE TABLE LOS_NORMALIZADORES.pregunta(
	id_pregunta BIGINT IDENTITY(1,1) PRIMARY KEY,
	pregunta VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.detalle_encuesta(
	id_detalle BIGINT IDENTITY(1,1) PRIMARY KEY,
	id_encuesta BIGINT REFERENCES LOS_NORMALIZADORES.encuesta(id_encuesta),
	id_pregunta BIGINT REFERENCES LOS_NORMALIZADORES.pregunta(id_pregunta),
	respuesta BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.examen_final(
	id_examen_final BIGINT IDENTITY(1,1) PRIMARY KEY,
	fecha DATETIME2,
	hora VARCHAR(255), 
	descripcion VARCHAR(255),
	id_curso BIGINT REFERENCES LOS_NORMALIZADORES.curso(id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.inscripcion_final(
	id_inscripcion_final BIGINT PRIMARY KEY,
	fecha DATETIME2,
	legajo_alumno BIGINT REFERENCES LOS_NORMALIZADORES.alumno(legajo_alumno),
	id_examen_final BIGINT REFERENCES LOS_NORMALIZADORES.examen_final(id_examen_final)
)
	
CREATE TABLE LOS_NORMALIZADORES.evaluacion_final(
	id_evaluacion_final BIGINT IDENTITY(1,1) PRIMARY KEY,
	nota BIGINT,
	presente BIT,
	id_profesor BIGINT REFERENCES LOS_NORMALIZADORES.profesor(id_profesor),
	id_inscripcion_final BIGINT REFERENCES LOS_NORMALIZADORES.inscripcion_final(id_inscripcion_final)
)