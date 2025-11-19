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

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_curso(
    id_curso BIGINT IDENTITY(1,1) PRIMARY KEY,
    nombre_curso NVARCHAR(255) UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.BI_hecho_cursada(
    id_tiempo BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_sede(id_sede),
    id_curso BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_curso(id_curso),
    porcentaje_aprobacion BIGINT,
    promedio_finalizacion BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos(
    id_rango_etario BIGINT IDENTITY(1,1) PRIMARY KEY,
    minimo BIGINT,
    maximo BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.BI_hecho_final(
    id_tiempo BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_sede(id_sede),
    id_categoria BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_categoria_curso(id_categoria),
    id_rango_etario BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos(id_rango_etario),
    promedio_nota BIGINT,
    porcentaje_ausentes BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_categoria, id_rango_etario)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_medio_de_pago(
    id_medio_de_pago BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_medio_de_pago NVARCHAR(255) UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.BI_hecho_pago(
    id_tiempo BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_sede(id_sede),
    id_categoria BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_categoria_curso(id_categoria),
    id_medio_de_pago BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_medio_de_pago(id_medio_de_pago),
    porcentaje_fuera_termino BIGINT,
    monto_adeudado BIGINT,
    monto_ingresos BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_categoria, id_medio_de_pago)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion(
    id_bloque_satisfaccion BIGINT IDENTITY(1,1) PRIMARY KEY,
    descripcion_bloque NVARCHAR(255) UNIQUE,
    minimo BIGINT,
    maximo BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores(
    id_rango_etario_profesor BIGINT IDENTITY(1,1) PRIMARY KEY,
    minimo BIGINT,
    maximo BIGINT
)

CREATE TABLE LOS_NORMALIZADORES.BI_hecho_encuesta(
    id_tiempo BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_sede(id_sede),
    id_rango_etario_profesor BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores(id_rango_etario_profesor),
    id_bloque_satisfaccion BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion(id_bloque_satisfaccion),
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

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_total_inscriptos(
    @id_curso BIGINT
)
RETURNS BIGINT
AS
BEGIN
    RETURN (
        SELECT COUNT(DISTINCT ea.legajo_alumno)
        FROM LOS_NORMALIZADORES.curso c
            JOIN LOS_NORMALIZADORES.modulo_por_curso mc ON c.id_curso = mc.id_curso
            JOIN LOS_NORMALIZADORES.evaluacion e ON e.id_modulo_curso = mc.id_modulo_curso
            JOIN LOS_NORMALIZADORES.evaluacion_por_alumno ea ON e.id_evaluacion = ea.id_evaluacion
            WHERE c.id_curso = @id_curso
    )
END
GO
CREATE FUNCTION LOS_NORMALIZADORES.FUNC_aprobados_cursada(
    @id_curso BIGINT
)
RETURNS BIGINT
AS
BEGIN
    RETURN
        (
        SELECT COUNT(DISTINCT aprobados.legajo_alumno)
        FROM (
            SELECT c.id_curso, ea.legajo_alumno
            FROM LOS_NORMALIZADORES.curso c
            JOIN LOS_NORMALIZADORES.modulo_por_curso mc ON c.id_curso = mc.id_curso
            JOIN LOS_NORMALIZADORES.evaluacion e ON e.id_modulo_curso = mc.id_modulo_curso
            JOIN LOS_NORMALIZADORES.evaluacion_por_alumno ea ON e.id_evaluacion = ea.id_evaluacion
            JOIN LOS_NORMALIZADORES.trabajo_practico tp ON tp.id_curso = c.id_curso AND tp.legajo_alumno = ea.legajo_alumno
            GROUP BY c.id_curso, ea.legajo_alumno, tp.nota
            HAVING tp.nota >= 4 AND ea.legajo_alumno IN (
                SELECT ea2.legajo_alumno
                FROM LOS_NORMALIZADORES.evaluacion_por_alumno ea2
                WHERE nota_evaluacion >= 4
                GROUP BY ea2.legajo_alumno
                HAVING COUNT(*) = (SELECT COUNT(*) FROM modulo_por_curso mc2 WHERE mc2.id_curso = @id_curso)
            )
        ) AS aprobados
        WHERE aprobados.id_curso = @id_curso
        )
END
GO

-- Migracion
CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_TURNO_CURSO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_turno_curso (descripcion_turno)
        SELECT 
            descripcion
        FROM LOS_NORMALIZADORES.turno
END

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_SEDE
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_sede (nombre_sede)
        SELECT 
            nombre
        FROM LOS_NORMALIZADORES.sede
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_TIEMPO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_tiempo (anio, cuatrimestre, mes)
    SELECT 
        f.anio,
        f.cuatrimestre,
        f.mes
    FROM(
        SELECT DISTINCT
            YEAR(i.fecha_inscripcion) AS anio,
            LOS_NORMALIZADORES.FUNC_cuatrimestre(i.fecha_inscripcion) AS cuatrimestre,
            MONTH(i.fecha_inscripcion) AS mes
        FROM LOS_NORMALIZADORES.inscripcion i

        UNION

        SELECT DISTINCT
            YEAR(c.fecha_inicio) AS anio,
            LOS_NORMALIZADORES.FUNC_cuatrimestre(c.fecha_fin) AS cuatrimestre,
            MONTH(c.fecha_inicio) AS mes
        FROM LOS_NORMALIZADORES.curso c 
    ) f
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_CATEGORIA
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_categoria_curso(descripcion_categoria)
        SELECT 
            descripcion
        FROM LOS_NORMALIZADORES.categoria
END
GO

CREATE OR ALTER PROCEDURE LOS_NORMALIZADORES.MIGRACION_HECHO_INSCRIPCION
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_hecho_inscripcion(id_tiempo, id_sede, id_turno, id_categoria, cantidad_inscriptos, cantidad_rechazados)
        SELECT 
            dt.id_tiempo,
            ds.id_sede,
            dtu.id_turno,
            dc.id_categoria,
            COUNT(estado) AS cantidad_inscripciones,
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
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_CURSO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_curso
        SELECT nombre FROM LOS_NORMALIZADORES.curso
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_CURSADA
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_hecho_cursada(id_tiempo, id_sede, id_curso, porcentaje_aprobacion, promedio_finalizacion)
        SELECT 
            dt.id_tiempo,
            ds.id_sede,
            dc.id_curso,
            LOS_NORMALIZADORES.FUNC_aprobados_cursada(c.id_curso) * 100.0 / LOS_NORMALIZADORES.FUNC_total_inscriptos(c.id_curso) porcentaje_aprobacion,

        FROM LOS_NORMALIZADORES.curso c
        JOIN LOS_NORMALIZADORES.sede s ON c.id_sede = s.id_sede
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON (dt.anio = YEAR(c.fecha_inicio) AND dt.cuatrimestre = LOS_NORMALIZADORES.FUNC_cuatrimestre(c.fecha_inicio) AND dt.mes = MONTH(c.fecha_inicio))
        JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON s.nombre = ds.nombre_sede
        JOIN LOS_NORMALIZADORES.BI_dimension_curso dc ON c.nombre = dc.nombre_curso
        GROUP BY dt.id_tiempo, ds.id_sede, dc.id_curso
        ORDER BY dc.id_curso
END
GO

-- Ejecutar Procedures
EXEC LOS_NORMALIZADORES.MIGRACION_TURNO_CURSO
EXEC LOS_NORMALIZADORES.MIGRACION_SEDE
EXEC LOS_NORMALIZADORES.MIGRACION_TIEMPO
EXEC LOS_NORMALIZADORES.MIGRACION_CATEGORIA
EXEC LOS_NORMALIZADORES.MIGRACION_HECHO_INSCRIPCION
EXEC LOS_NORMALIZADORES.MIGRAR_CURSO


-- Vista 1
GO
CREATE VIEW LOS_NORMALIZADORES.VW_BI_inscripciones_cat_turnos 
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

-- Vista 2
CREATE VIEW LOS_NORMALIZADORES.VW_BI_inscripciones_tasa_rechazo
AS
    SELECT
        dti.mes,
        ds.nombre_sede,
        CASE 
            WHEN SUM(hi.cantidad_inscriptos) = 0 THEN 0
            ELSE CAST(SUM(hi.cantidad_rechazados) AS FLOAT) / CAST(SUM(hi.cantidad_inscriptos) AS FLOAT) * 100
        END AS tasa_rechazo
    FROM LOS_NORMALIZADORES.BI_hecho_inscripcion hi
    JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON ds.id_sede = hi.id_sede
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hi.id_tiempo = dti.id_tiempo)
    GROUP BY 
        dti.mes,
        ds.nombre_sede