-- Creación de tablas
CREATE TABLE LOS_NORMALIZADORES.BI_dimension_turno_curso(
    id_turno BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_turno VARCHAR(255) UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_sede(
    id_sede BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre_sede NVARCHAR(255) UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_categoria_curso(
    id_categoria BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_categoria NVARCHAR(255) UNIQUE
) 

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_tiempo(
    id_tiempo BIGINT IDENTITY(1,1) PRIMARY KEY,
    anio BIGINT,
    cuatrimestre BIGINT,
    mes BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.BI_hecho_inscripcion(
    id_tiempo BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_sede(id_sede),
    id_turno BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_turno_curso(id_turno),
    id_categoria BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_categoria_curso(id_categoria),
    cantidad_inscriptos BIGINT,
    cantidad_rechazados BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_turno, id_categoria)
)

CREATE TABLE BI_dimension_curso(
    id_curso BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre_curso NVARCHAR(255) UNIQUE
)

CREATE TABLE BI_hecho_cursada(
    id_tiempo BIGINT REFERENCES BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES BI_dimension_sede(id_sede),
    id_curso BIGINT REFERENCES BI_dimension_curso(id_curso),
    porcentaje_aprobacion BIGINT,
    promedio_finalizacion BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_curso)
)

CREATE TABLE BI_dimension_rango_etario_alumnos(
    id_rango_etario BIGINT IDENTITY(1,1) PRIMARY KEY,
    minimo BIGINT,
    maximo BIGINT
)

CREATE TABLE BI_hecho_final(
    id_tiempo BIGINT REFERENCES BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES BI_dimension_sede(id_sede),
    id_categoria BIGINT REFERENCES BI_dimension_categoria_curso(id_categoria),
    id_rango_etario BIGINT REFERENCES BI_dimension_rango_etario_alumnos(id_rango_etario),
    promedio_nota BIGINT,
    porcentaje_ausentes BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_categoria, id_rango_etario)
)

CREATE TABLE BI_dimension_medio_de_pago(
    id_medio_de_pago BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_medio_de_pago NVARCHAR(255) UNIQUE
)

CREATE TABLE BI_hecho_pago(
    id_tiempo BIGINT REFERENCES BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES BI_dimension_sede(id_sede),
    id_categoria BIGINT REFERENCES BI_dimension_categoria_curso(id_categoria),
    id_medio_de_pago BIGINT REFERENCES BI_dimension_medio_de_pago(id_medio_de_pago),
    porcentaje_fuera_termino BIGINT,
    monto_adeudado BIGINT,
    monto_ingresos BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_categoria, id_medio_de_pago)
)

CREATE TABLE BI_dimension_bloque_de_satisfaccion(
    id_bloque_satisfaccion BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_bloque NVARCHAR(255) UNIQUE,
    minimo BIGINT,
    maximo BIGINT
)

CREATE TABLE BI_dimension_rango_etario_profesores(
    id_rango_etario_profesor BIGINT IDENTITY(1,1) PRIMARY KEY,
    minimo BIGINT,
    maximo BIGINT
)

CREATE TABLE BI_hecho_encuesta(
    id_tiempo BIGINT REFERENCES BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES BI_dimension_sede(id_sede),
    id_rango_etario_profesor BIGINT REFERENCES BI_dimension_rango_etario_profesores(id_rango_etario_profesor),
    id_bloque_satisfaccion BIGINT REFERENCES BI_dimension_bloque_de_satisfaccion(id_bloque_satisfaccion),
    cantidad_satisfaccion BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_bloque_satisfaccion, id_rango_etario_profesor)
)

-- Funciones
GO
CREATE FUNCTION LOS_NORMALIZADORES.FUNC_cuatrimestre(
    @fecha DATETIME
) 
RETURNS DECIMAL(1)
AS
BEGIN
    RETURN
        CASE
            WHEN MONTH(@fecha) BETWEEN 1 AND 4 THEN 1
            WHEN MONTH(@fecha) BETWEEN 5 AND 8 THEN 2
            ELSE 3
        END
END
GO

-- Migracion
CREATE OR ALTER PROCEDURE LOS_NORMALIZADORES.MIGRACION_TURNO_CURSO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_turno_curso (descripcion_turno)
        SELECT 
            descripcion
        FROM LOS_NORMALIZADORES.turno
END

CREATE OR ALTER PROCEDURE LOS_NORMALIZADORES.MIGRACION_SEDE
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_sede (nombre_sede)
        SELECT 
            nombre
        FROM LOS_NORMALIZADORES.sede
END

CREATE OR ALTER PROCEDURE LOS_NORMALIZADORES.MIGRACION_TIEMPO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_tiempo (anio, cuatrimestre, mes)
        SELECT DISTINCT
            YEAR(i.fecha_inscripcion),
            LOS_NORMALIZADORES.FUNC_cuatrimestre(i.fecha_inscripcion),
            MONTH(i.fecha_inscripcion)
        FROM LOS_NORMALIZADORES.inscripcion i
END

CREATE OR ALTER PROCEDURE LOS_NORMALIZADORES.MIGRACION_CATEGORIA
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_categoria_curso(descripcion_categoria)
        SELECT 
            descripcion
        FROM LOS_NORMALIZADORES.categoria
END

CREATE OR ALTER PROCEDURE LOS_NORMALIZADORES.MIGRACION_HECHO_INSCRIPCION
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_hecho_inscripcion(id_tiempo, id_sede, id_turno, id_categoria, cantidad_inscriptos, cantidad_rechazados)
        SELECT 
            dt.id_tiempo,
            ds.id_sede,
            dtu.id_turno,
            dc.id_categoria,
            SUM (CASE WHEN estado = 'Confirmada' THEN 1 ELSE 0 END) AS cantidad_inscriptos,
            SUM (CASE WHEN estado = 'Rechazada' THEN 1 ELSE 0 END) AS cantidad_rechazados
        FROM LOS_NORMALIZADORES.inscripcion i
        JOIN LOS_NORMALIZADORES.estado_inscripcion ei ON i.id_estado = ei.id_estado
        JOIN LOS_NORMALIZADORES.curso c ON i.id_curso = c.id_curso
        JOIN LOS_NORMALIZADORES.sede s ON c.id_sede = s.id_sede
        JOIN LOS_NORMALIZADORES.turno t ON c.id_turno = t.id_turno
        JOIN LOS_NORMALIZADORES.categoria ca ON c.id_categoria = ca.id_categoria
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON (dt.anio = YEAR(i.fecha_inscripcion) AND dt.cuatrimestre = LOS_NORMALIZADORES.FUNC_cuatrimestre(i.fecha_inscripcion) AND dt.mes = MONTH(i.fecha_inscripcion))
        JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON s.nombre = ds.nombre_sede
        JOIN LOS_NORMALIZADORES.BI_dimension_turno_curso dtu ON t.descripcion = dtu.descripcion_turno
        JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dc ON ca.descripcion = dc.descripcion_categoria
        GROUP BY dt.id_tiempo, ds.id_sede, dtu.id_turno, dc.id_categoria
END

EXEC LOS_NORMALIZADORES.MIGRACION_TURNO_CURSO
EXEC LOS_NORMALIZADORES.MIGRACION_SEDE
EXEC LOS_NORMALIZADORES.MIGRACION_TIEMPO
EXEC LOS_NORMALIZADORES.MIGRACION_CATEGORIA
EXEC LOS_NORMALIZADORES.MIGRACION_HECHO_INSCRIPCION



-- Vista 1 -------------------------------------------
GO
CREATE OR ALTER VIEW LOS_NORMALIZADORES.VW_BI_inscripciones_cat_turnos 
AS
    SELECT 
        TOP 3
        dti.anio,
        ds.nombre_sede,
        dc.descripcion_categoria,
        dt.descripcion_turno,
        SUM(hi.cantidad_inscriptos) AS total_inscriptos
    FROM LOS_NORMALIZADORES.BI_hecho_inscripcion hi
    JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON ds.id_sede = hi.id_sede
    JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dc ON (hi.id_categoria = dc.id_categoria)
    JOIN LOS_NORMALIZADORES.BI_dimension_turno_curso dt ON (hi.id_turno = dt.id_turno)
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hi.id_tiempo = dti.id_tiempo)
    GROUP BY 
        dti.anio,
        ds.nombre_sede,
        dc.descripcion_categoria,
        dt.descripcion_turno
    ORDER BY SUM(hi.cantidad_inscriptos) DESC