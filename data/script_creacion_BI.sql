-- Creación de tablas
CREATE TABLE LOS_NORMALIZADORES.BI_dimension_turno_curso(
    id_turno BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_turno VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_estado_inscripcion(
    id_estado BIGINT IDENTITY(1,1) PRIMARY KEY, 
    descripcion_estado VARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_sede(
    id_sede BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre_sede NVARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_categoria_curso(
    id_categoria BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_categoria NVARCHAR(255)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_tiempo(
    id_tiempo BIGINT IDENTITY(1,1) PRIMARY KEY,
    anio BIGINT,
    cuatrimestre BIGINT,
    mes BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.BI_hecho_inscripcion(
    id_tiempo BIGINT PRIMARY KEY REFERENCES BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT PRIMARY KEY REFERENCES BI_dimension_sede(id_sede),
    id_turno BIGINT PRIMARY KEY REFERENCES BI_dimension_turno_curso(id_turno),
    id_categoria BIGINT PRIMARY KEY REFERENCES BI_dimension_categoria_curso(id_categoria),
    id_estado BIGINT PRIMARY KEY REFERENCES BI_dimension_estado_inscripcion(id_estado),
    cantidad_inscriptos BIGINT,
    cantidad_rechazados BIGINT
)

-- Funciones
CREATE FUNCTION LOS_NORMALIZADORES.cuatrimestre(
    @fecha DATETIME
) 
RETURNS DECIMAL(1)
AS
BEGIN
    RETURN (
        SELECT 
            CASE
                WHEN month(@fecha) BETWEEN 1 AND 4 THEN 1
                WHEN month(@fecha) BETWEEN 5 AND 8 THEN 2
                ELSE 3
            END
    )
END
GO

-- Vista 1 -------------------------------------------
CREATE OR ALTER VIEW LOS_NORMALIZADORES.VW_BI_inscripciones_cat_turnos 
AS
    SELECT 
        --TOP 3
        dti.anio,
        hi.id_sede,
        dc.descripcion_categoria,
        dt.descripcion_turno,
        SUM(hi.cantidad_inscriptos) AS total_inscriptos
    FROM LOS_NORMALIZADORES.BI_hecho_inscripcion hi
    JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dc ON (hi.id_categoria = dc.id_categoria)
    JOIN LOS_NORMALIZADORES.BI_dimension_turno_curso dt ON (hi.id_turno = dt.id_turno)
    JOIN LOS_NORMALIZADORES.BI.BI_dimension_tiempo dti ON (hi.id_tiempo = dt.id_tiempo)
    GROUP BY 
        dti.anio,
        hi.id_sede,
        dc.descripcion_categoria,
        dt.descripcion_turno
    ORDER BY SUM(hi.cantidad_inscriptos) DESC