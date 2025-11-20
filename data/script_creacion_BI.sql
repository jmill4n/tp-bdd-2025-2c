-------------------------------------------
-- ELIMINAR VISTAS
-------------------------------------------
IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_inscripciones_cat_turnos', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_inscripciones_cat_turnos;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_inscripciones_tasa_rechazo', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_inscripciones_tasa_rechazo;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_desempenio_cursada_sede', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_desempenio_cursada_sede;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_promedio_finalizacion_curso', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_promedio_finalizacion_curso;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_nota_promedio_finales', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_nota_promedio_finales;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_ausentismo_finales', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_ausentismo_finales;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_desvio_pagos', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_desvio_pagos;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_morosidad_mensual', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_morosidad_mensual;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_ingreso_categoria_curso', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_ingreso_categoria_curso;

IF OBJECT_ID('LOS_NORMALIZADORES.VW_BI_indice_satisfaccion', 'V') IS NOT NULL
    DROP VIEW LOS_NORMALIZADORES.VW_BI_indice_satisfaccion;


-------------------------------------------
-- ELIMINAR FUNCIONES
-------------------------------------------
IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_cuatrimestre', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_cuatrimestre;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_semestre', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_semestre;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_total_inscriptos', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_total_inscriptos;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_aprobados_cursada', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_aprobados_cursada;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_duracion_finalizacion_dias', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_duracion_finalizacion_dias;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_rango_etario_alumno', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_rango_etario_alumno;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_medio_de_pago_no_pago', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_medio_de_pago_no_pago;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_rango_etario_profesor', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_rango_etario_profesor;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_bloque_satisfaccion', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_bloque_satisfaccion;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_minimo_segun_bloque_satisfaccion', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_minimo_segun_bloque_satisfaccion;

IF OBJECT_ID('LOS_NORMALIZADORES.FUNC_maximo_segun_bloque_satisfaccion', 'FN') IS NOT NULL
    DROP FUNCTION LOS_NORMALIZADORES.FUNC_maximo_segun_bloque_satisfaccion;
-------------------------------------------
-- ELIMINAR PROCEDURES
-------------------------------------------
IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_TURNO_CURSO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_TURNO_CURSO;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_SEDE', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_SEDE;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_TIEMPO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_TIEMPO;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_CATEGORIA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_CATEGORIA;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_HECHO_INSCRIPCION', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_HECHO_INSCRIPCION;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_CURSO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_CURSO;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_HECHO_CURSADA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_CURSADA;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_ALUMNOS', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_ALUMNOS;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_PROFESORES', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_PROFESORES;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRACION_BLOQUE_DE_SATISFACCION', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRACION_BLOQUE_DE_SATISFACCION;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_HECHO_FINAL', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_FINAL;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_MEDIO_DE_PAGO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_MEDIO_DE_PAGO;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_HECHO_PAGO', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_PAGO;

IF OBJECT_ID('LOS_NORMALIZADORES.MIGRAR_HECHO_ENCUESTA', 'P') IS NOT NULL
    DROP PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_ENCUESTA;

-------------------------------------------
-- ELIMINAR TABLAS (hechos primero, luego dimensiones)
-------------------------------------------

-- HECHOS
IF OBJECT_ID('LOS_NORMALIZADORES.BI_hecho_inscripcion', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_hecho_inscripcion;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_hecho_cursada', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_hecho_cursada;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_hecho_final', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_hecho_final;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_hecho_pago', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_hecho_pago;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_hecho_encuesta', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_hecho_encuesta;


-- DIMENSIONES
IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_turno_curso', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_turno_curso;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_sede', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_sede;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_categoria_curso', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_categoria_curso;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_tiempo', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_tiempo;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_curso', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_curso;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_medio_de_pago', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_medio_de_pago;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion;

IF OBJECT_ID('LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores', 'U') IS NOT NULL
    DROP TABLE LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores;


-------------------------------------------
-- FIN
-------------------------------------------
PRINT 'Se eliminaron todas las vistas, funciones, SP y tablas BI.';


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
    semestre BIGINT,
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
    id_categoria BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_categoria_curso(id_categoria),
    duracion_finalizacion_dias BIGINT,
    cantidad_aprobados BIGINT,
    cantidad_inscriptos BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_curso)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos(
    id_rango_etario_alumno BIGINT IDENTITY(1,1) PRIMARY KEY,
    minimo BIGINT,
    maximo BIGINT,
    descripcion NVARCHAR(50) UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.BI_hecho_final(
    id_tiempo BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_tiempo(id_tiempo),
    id_sede BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_sede(id_sede),
    id_categoria BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_categoria_curso(id_categoria),
    id_rango_etario_alumno BIGINT REFERENCES LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos(id_rango_etario_alumno),
    suma_notas BIGINT,
    total_ausentes BIGINT,
    total_inscriptos BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_categoria, id_rango_etario_alumno)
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
    cantidad_pagos BIGINT,
    cantidad_fuera_termino BIGINT,
    monto_esperado BIGINT,
    monto_adeudado BIGINT,
    monto_ingresos BIGINT,
    PRIMARY KEY(id_tiempo, id_sede, id_categoria, id_medio_de_pago)
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion(
    id_bloque_satisfaccion BIGINT IDENTITY(1,1) PRIMARY KEY,
    minimo BIGINT,
    maximo BIGINT,
    descripcion_bloque NVARCHAR(255) UNIQUE
)

CREATE TABLE LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores(
    id_rango_etario_profesor BIGINT IDENTITY(1,1) PRIMARY KEY,
    minimo BIGINT,
    maximo BIGINT,
    descripcion NVARCHAR(255) UNIQUE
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

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_semestre(
    @fecha DATETIME
)
RETURNS DECIMAL(1)
AS
BEGIN
    RETURN
        CASE
            WHEN MONTH(@fecha) BETWEEN 1 AND 6 THEN 1
            ELSE 2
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
        SELECT 
            COUNT(DISTINCT i.legajo_alumno)
        FROM LOS_NORMALIZADORES.inscripcion i
        JOIN LOS_NORMALIZADORES.estado_inscripcion ei ON i.id_estado = ei.id_estado
        WHERE i.id_curso = @id_curso AND ei.estado = 'Confirmada'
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

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_duracion_finalizacion_dias(
    @id_curso BIGINT
)
RETURNS BIGINT
AS
BEGIN
    RETURN
        (
            SELECT SUM(notas.dias)
            FROM (
                SELECT ifi.legajo_alumno, DATEDIFF(day, c.fecha_inicio, f.fecha) AS dias
                FROM LOS_NORMALIZADORES.curso c
                JOIN LOS_NORMALIZADORES.examen_final f ON c.id_curso = f.id_curso
                JOIN LOS_NORMALIZADORES.inscripcion_final ifi ON f.id_examen_final = ifi.id_examen_final
                JOIN LOS_NORMALIZADORES.evaluacion_final ef ON ifi.id_inscripcion_final = ef.id_inscripcion_final
                WHERE c.id_curso = @id_curso AND ef.presente = 1 AND ef.nota >= 4
                GROUP BY ifi.legajo_alumno, c.id_curso, c.fecha_inicio, f.fecha
            ) AS notas
        )
END
GO

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_rango_etario_alumno(
    @fecha_nacimiento DATETIME2
)
RETURNS BIGINT --El id_rango_etario_alumno
AS
BEGIN
    DECLARE @edad BIGINT
    SET @edad = DATEDIFF(YEAR, @fecha_nacimiento, GETDATE())

    RETURN 
        (
            SELECT id_rango_etario_alumno
            FROM LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos
            WHERE @edad BETWEEN minimo AND maximo
        )
END
GO

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_rango_etario_profesor(
    @fecha_nacimiento DATETIME2
)
RETURNS BIGINT --El id_rango_etario_profesor
AS
BEGIN
    DECLARE @edad BIGINT
    SET @edad = DATEDIFF(YEAR, @fecha_nacimiento, GETDATE())

    RETURN 
        (
            SELECT id_rango_etario_profesor
            FROM LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores
            WHERE @edad BETWEEN minimo AND maximo
        )
END
GO

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_medio_de_pago_no_pago()
RETURNS BIGINT
AS
BEGIN
    RETURN (
        SELECT id_medio_de_pago
        FROM LOS_NORMALIZADORES.BI_dimension_medio_de_pago
        WHERE descripcion_medio_de_pago = 'No Pago'
    )
END
GO

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_bloque_satisfaccion(
    @puntaje BIGINT
)
RETURNS BIGINT
AS
BEGIN
    RETURN (
        SELECT id_bloque_satisfaccion
        FROM LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion
        WHERE @puntaje BETWEEN minimo AND maximo
    )
END
GO

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_minimo_segun_bloque_satisfaccion(
    @bloque_satisfaccion BIGINT
)
RETURNS BIGINT
AS
BEGIN
    RETURN (
        SELECT minimo
        FROM LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion
        WHERE id_bloque_satisfaccion = @bloque_satisfaccion
    )
END
GO

CREATE FUNCTION LOS_NORMALIZADORES.FUNC_maximo_segun_bloque_satisfaccion(
    @bloque_satisfaccion BIGINT
)
RETURNS BIGINT
AS
BEGIN
    RETURN (
        SELECT maximo
        FROM LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion
        WHERE id_bloque_satisfaccion = @bloque_satisfaccion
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
GO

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
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_tiempo (anio, semestre, cuatrimestre, mes)
    SELECT 
        f.anio,
        f.semestre,
        f.cuatrimestre,
        f.mes
    FROM(
        SELECT DISTINCT
            YEAR(i.fecha_inscripcion) AS anio,
            LOS_NORMALIZADORES.FUNC_semestre(i.fecha_inscripcion) AS semestre,
            LOS_NORMALIZADORES.FUNC_cuatrimestre(i.fecha_inscripcion) AS cuatrimestre,
            MONTH(i.fecha_inscripcion) AS mes
        FROM LOS_NORMALIZADORES.inscripcion i

        UNION

        SELECT DISTINCT
            YEAR(c.fecha_inicio) AS anio,
            LOS_NORMALIZADORES.FUNC_semestre(c.fecha_inicio) AS semestre,
            LOS_NORMALIZADORES.FUNC_cuatrimestre(c.fecha_fin) AS cuatrimestre,
            MONTH(c.fecha_inicio) AS mes
        FROM LOS_NORMALIZADORES.curso c 

        UNION

        SELECT DISTINCT
            YEAR(ef.fecha) AS anio,
            LOS_NORMALIZADORES.FUNC_semestre(ef.fecha) AS semestre,
            LOS_NORMALIZADORES.FUNC_cuatrimestre(ef.fecha) AS cuatrimestre,
            MONTH(ef.fecha) AS mes
        FROM LOS_NORMALIZADORES.examen_final ef 

        UNION

        SELECT DISTINCT
            YEAR(f.fecha_emision) AS anio,
            LOS_NORMALIZADORES.FUNC_semestre(f.fecha_emision) AS semestre,
            LOS_NORMALIZADORES.FUNC_cuatrimestre(f.fecha_emision) AS cuatrimestre,
            MONTH(f.fecha_emision) AS mes
        FROM LOS_NORMALIZADORES.factura f 

        UNION

        SELECT DISTINCT
            YEAR(e.fecha_registro) AS anio,
            LOS_NORMALIZADORES.FUNC_semestre(e.fecha_registro) AS semestre,
            LOS_NORMALIZADORES.FUNC_cuatrimestre(e.fecha_registro) AS cuatrimestre,
            MONTH(e.fecha_registro) AS mes
        FROM LOS_NORMALIZADORES.encuesta e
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
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON (dt.anio = YEAR(i.fecha_inscripcion) AND dt.semestre = LOS_NORMALIZADORES.FUNC_semestre(i.fecha_inscripcion) AND dt.cuatrimestre = LOS_NORMALIZADORES.FUNC_cuatrimestre(i.fecha_inscripcion) AND dt.mes = MONTH(i.fecha_inscripcion))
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
    INSERT INTO LOS_NORMALIZADORES.BI_hecho_cursada(id_tiempo, id_sede, id_curso, id_categoria, duracion_finalizacion_dias, cantidad_aprobados, cantidad_inscriptos)
        SELECT 
            dt.id_tiempo,
            ds.id_sede,
            dc.id_curso,
            dcc.id_categoria,
            LOS_NORMALIZADORES.FUNC_duracion_finalizacion_dias(c.id_curso),
            LOS_NORMALIZADORES.FUNC_aprobados_cursada(c.id_curso),
            LOS_NORMALIZADORES.FUNC_total_inscriptos(c.id_curso)
        FROM LOS_NORMALIZADORES.curso c
        JOIN LOS_NORMALIZADORES.sede s ON c.id_sede = s.id_sede
        JOIN LOS_NORMALIZADORES.categoria ca ON c.id_categoria = ca.id_categoria
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON (dt.anio = YEAR(c.fecha_inicio) AND dt.semestre = LOS_NORMALIZADORES.FUNC_semestre(c.fecha_inicio) AND dt.cuatrimestre = LOS_NORMALIZADORES.FUNC_cuatrimestre(c.fecha_inicio) AND dt.mes = MONTH(c.fecha_inicio))
        JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON s.nombre = ds.nombre_sede
        JOIN LOS_NORMALIZADORES.BI_dimension_curso dc ON c.nombre = dc.nombre_curso
        JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dcc ON ca.descripcion = dcc.descripcion_categoria
        GROUP BY dt.id_tiempo, ds.id_sede, c.id_curso, dc.id_curso, dcc.id_categoria
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_ALUMNOS
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos (minimo, maximo, descripcion)
    VALUES (0,24, 'Menor de 25'), -- 1
           (25,34, 'Entre 25 y 35'), -- 2
           (35,49, 'Entre 35 y 50'), -- 3
           (50,100, 'Mayor de 50') -- 4
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_FINAL
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_hecho_final (id_tiempo, id_sede, id_categoria, id_rango_etario_alumno, suma_notas, total_ausentes, total_inscriptos)  
    (   SELECT 
            dt.id_tiempo,
            ds.id_sede,
            dcc.id_categoria,
            LOS_NORMALIZADORES.FUNC_rango_etario_alumno(a.fecha_nacimiento) AS id_rango_etario_alumno,
            COALESCE(SUM(eva.nota),0) AS suma_notas,
            SUM(CASE WHEN eva.presente = 0 THEN 1 ELSE 0 END) AS total_ausentes,
            COUNT(*) AS total_inscriptos
        FROM LOS_NORMALIZADORES.examen_final ef
        JOIN LOS_NORMALIZADORES.inscripcion_final ifi ON ef.id_examen_final = ifi.id_examen_final
        JOIN LOS_NORMALIZADORES.alumno a ON ifi.legajo_alumno = a.legajo_alumno
        JOIN LOS_NORMALIZADORES.evaluacion_final eva ON ifi.id_inscripcion_final = eva.id_inscripcion_final
        JOIN LOS_NORMALIZADORES.curso c ON ef.id_curso = c.id_curso
        JOIN LOS_NORMALIZADORES.sede s ON c.id_sede = s.id_sede
        JOIN LOS_NORMALIZADORES.categoria ca ON c.id_categoria = ca.id_categoria
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON (dt.anio = YEAR(ef.fecha) AND dt.semestre = LOS_NORMALIZADORES.FUNC_semestre(ef.fecha) AND dt.cuatrimestre = LOS_NORMALIZADORES.FUNC_cuatrimestre(ef.fecha) AND dt.mes = MONTH(ef.fecha))
        JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON s.nombre = ds.nombre_sede
        JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dcc ON ca.descripcion = dcc.descripcion_categoria
        GROUP BY dt.id_tiempo, ds.id_sede, dcc.id_categoria, LOS_NORMALIZADORES.FUNC_rango_etario_alumno(a.fecha_nacimiento)
    )
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_MEDIO_DE_PAGO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_medio_de_pago (descripcion_medio_de_pago)
        SELECT descripcion FROM LOS_NORMALIZADORES.medio_de_pago

    INSERT INTO LOS_NORMALIZADORES.BI_dimension_medio_de_pago (descripcion_medio_de_pago)
        VALUES ('No Pago')
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_PAGO
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_hecho_pago (id_tiempo, id_sede, id_categoria, id_medio_de_pago, cantidad_pagos, cantidad_fuera_termino, monto_esperado, monto_adeudado, monto_ingresos)
        SELECT 
            dt.id_tiempo,
            ds.id_sede,
            dcc.id_categoria,
            dmp.id_medio_de_pago,
            COUNT(p.id_pago) AS cantidad_pagos,
            SUM(CASE WHEN p.fecha > f.fecha_vencimiento THEN 1 ELSE 0 END) AS cantidad_fuera_termino,
            SUM(f.total) AS monto_esperado,
            SUM(CASE WHEN p.id_pago IS NULL THEN f.total ELSE 0 END) AS monto_adeudado,
            SUM(COALESCE(p.importe, 0)) AS monto_ingresos 
        FROM LOS_NORMALIZADORES.factura f
        JOIN LOS_NORMALIZADORES.detalle_factura df ON f.id_factura = df.id_factura
        JOIN LOS_NORMALIZADORES.curso c ON df.id_curso = c.id_curso
        JOIN LOS_NORMALIZADORES.sede s ON c.id_sede = s.id_sede
        JOIN LOS_NORMALIZADORES.categoria ca ON c.id_categoria = ca.id_categoria
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON (dt.anio = YEAR(f.fecha_emision) AND dt.semestre = LOS_NORMALIZADORES.FUNC_semestre(f.fecha_emision) AND dt.cuatrimestre = LOS_NORMALIZADORES.FUNC_cuatrimestre(f.fecha_emision) AND dt.mes = MONTH(f.fecha_emision))
        JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON s.nombre = ds.nombre_sede
        JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dcc ON ca.descripcion = dcc.descripcion_categoria
        LEFT JOIN LOS_NORMALIZADORES.pago p ON f.id_factura = p.id_factura
        LEFT JOIN LOS_NORMALIZADORES.medio_de_pago mp ON p.id_medio_de_pago = mp.id_medio_de_pago
        LEFT JOIN LOS_NORMALIZADORES.BI_dimension_medio_de_pago dmp ON COALESCE(mp.descripcion, 'No Pago') = dmp.descripcion_medio_de_pago
        GROUP BY dt.id_tiempo, ds.id_sede, dcc.id_categoria, dmp.id_medio_de_pago
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_PROFESORES
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores (minimo, maximo, descripcion)
    VALUES (25,34, 'Entre 25 y 35'), -- 1
           (35,49, 'Entre 35 y 50'), -- 2
           (50,100, 'Mayor de 50') -- 3
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRACION_BLOQUE_DE_SATISFACCION
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion (minimo, maximo, descripcion_bloque)
    VALUES (7,10, 'Satisfechos'), -- 3
           (5,6, 'Neutrales'), -- 2
           (1,4, 'Insatisfechos') -- 1
END
GO

CREATE PROCEDURE LOS_NORMALIZADORES.MIGRAR_HECHO_ENCUESTA
AS
BEGIN
    INSERT INTO LOS_NORMALIZADORES.BI_hecho_encuesta (id_tiempo, id_sede, id_rango_etario_profesor, id_bloque_satisfaccion, cantidad_satisfaccion)
        SELECT 
            dt.id_tiempo,
            ds.id_sede,
            LOS_NORMALIZADORES.FUNC_rango_etario_profesor(p.fecha_nacimiento) AS id_rango_etario_profesor,
            LOS_NORMALIZADORES.FUNC_bloque_satisfaccion(de.respuesta) AS id_bloque_satisfaccion,
            SUM(CASE WHEN respuesta BETWEEN LOS_NORMALIZADORES.FUNC_minimo_segun_bloque_satisfaccion(LOS_NORMALIZADORES.FUNC_bloque_satisfaccion(de.respuesta)) AND LOS_NORMALIZADORES.FUNC_maximo_segun_bloque_satisfaccion(LOS_NORMALIZADORES.FUNC_bloque_satisfaccion(de.respuesta)) THEN 1 ELSE 0 END) AS cantidad_satisfaccion
        FROM LOS_NORMALIZADORES.encuesta e
        JOIN LOS_NORMALIZADORES.curso c ON e.id_curso = c.id_curso
        JOIN LOS_NORMALIZADORES.sede s ON c.id_sede = s.id_sede
        JOIN LOS_NORMALIZADORES.profesor p ON c.id_profesor = p.id_profesor
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON (dt.anio = YEAR(e.fecha_registro) AND dt.semestre = LOS_NORMALIZADORES.FUNC_semestre(e.fecha_registro) AND dt.cuatrimestre = LOS_NORMALIZADORES.FUNC_cuatrimestre(e.fecha_registro) AND dt.mes = MONTH(e.fecha_registro))
        JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON s.nombre = ds.nombre_sede
        JOIN LOS_NORMALIZADORES.detalle_encuesta de ON e.id_encuesta = de.id_encuesta
        GROUP BY dt.id_tiempo, ds.id_sede, LOS_NORMALIZADORES.FUNC_rango_etario_profesor(p.fecha_nacimiento), LOS_NORMALIZADORES.FUNC_bloque_satisfaccion(de.respuesta)

END
GO

-- Ejecutar Procedures
EXEC LOS_NORMALIZADORES.MIGRACION_TURNO_CURSO
EXEC LOS_NORMALIZADORES.MIGRACION_SEDE
EXEC LOS_NORMALIZADORES.MIGRACION_TIEMPO
EXEC LOS_NORMALIZADORES.MIGRACION_CATEGORIA
EXEC LOS_NORMALIZADORES.MIGRACION_HECHO_INSCRIPCION
EXEC LOS_NORMALIZADORES.MIGRAR_CURSO
EXEC LOS_NORMALIZADORES.MIGRAR_HECHO_CURSADA
EXEC LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_ALUMNOS
EXEC LOS_NORMALIZADORES.MIGRAR_HECHO_FINAL
EXEC LOS_NORMALIZADORES.MIGRAR_MEDIO_DE_PAGO
EXEC LOS_NORMALIZADORES.MIGRAR_HECHO_PAGO
EXEC LOS_NORMALIZADORES.MIGRAR_RANGO_ETARIO_PROFESORES
EXEC LOS_NORMALIZADORES.MIGRACION_BLOQUE_DE_SATISFACCION
EXEC LOS_NORMALIZADORES.MIGRAR_HECHO_ENCUESTA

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
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_inscripciones_cat_turnos
GO
-- Vista 2
CREATE VIEW LOS_NORMALIZADORES.VW_BI_inscripciones_tasa_rechazo
AS
    SELECT
        dti.mes,
        ds.nombre_sede,
        CASE 
            WHEN SUM(hi.cantidad_inscriptos) = 0 THEN 0
            ELSE CAST(SUM(hi.cantidad_rechazados) * 100.0 / SUM(hi.cantidad_inscriptos) AS DECIMAL(18,2))
        END AS tasa_rechazo
    FROM LOS_NORMALIZADORES.BI_hecho_inscripcion hi
    JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON ds.id_sede = hi.id_sede
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hi.id_tiempo = dti.id_tiempo)
    GROUP BY 
        dti.mes,
        ds.nombre_sede
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_inscripciones_tasa_rechazo
GO
-- vista 3

CREATE VIEW LOS_NORMALIZADORES.VW_BI_desempenio_cursada_sede
AS
    SELECT
        ds.nombre_sede,
        dti.anio,
        CAST(SUM(hc.cantidad_aprobados) * 100.0 / SUM(hc.cantidad_inscriptos) AS DECIMAL(18,2))  AS porcentaje_aprobacion
    FROM LOS_NORMALIZADORES.BI_hecho_cursada hc
    JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON ds.id_sede = hc.id_sede
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hc.id_tiempo = dti.id_tiempo)
    GROUP BY ds.nombre_sede, dti.anio
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_desempenio_cursada_sede
GO

-- vista 4
CREATE VIEW LOS_NORMALIZADORES.VW_BI_promedio_finalizacion_curso
AS
    SELECT
        dc.descripcion_categoria,
        dti.anio,
        CAST(SUM(hc.duracion_finalizacion_dias) * 1.0 / SUM(hc.cantidad_aprobados) AS DECIMAL(18,2)) AS promedio_dias_finalizacion
    FROM LOS_NORMALIZADORES.BI_hecho_cursada hc
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hc.id_tiempo = dti.id_tiempo)
    JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dc ON (hc.id_categoria = dc.id_categoria)
    GROUP BY dc.descripcion_categoria, dti.anio
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_promedio_finalizacion_curso
GO

-- vista 5
CREATE VIEW LOS_NORMALIZADORES.VW_BI_nota_promedio_finales
AS
    SELECT 
        drea.descripcion AS rango_etario,
        dc.descripcion_categoria,
        dti.semestre,
        CAST(SUM(hf.suma_notas) * 1.0/ SUM(hf.total_inscriptos) AS DECIMAL(18,2)) AS nota_promedio
    FROM LOS_NORMALIZADORES.BI_hecho_final hf
    JOIN LOS_NORMALIZADORES.BI_dimension_rango_etario_alumnos drea ON (hf.id_rango_etario_alumno = drea.id_rango_etario_alumno)
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hf.id_tiempo = dti.id_tiempo)
    JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dc ON (hf.id_categoria = dc.id_categoria)
    GROUP BY drea.descripcion, dc.descripcion_categoria, dti.semestre
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_nota_promedio_finales
GO
-- vista 6
CREATE VIEW LOS_NORMALIZADORES.VW_BI_ausentismo_finales
AS
    SELECT
        dti.semestre,
        ds.nombre_sede,
        CAST(SUM(hf.total_ausentes) * 100.0 / SUM(hf.total_inscriptos) AS DECIMAL(18,2)) AS porcentaje_ausentismo
    FROM LOS_NORMALIZADORES.BI_hecho_final hf
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hf.id_tiempo = dti.id_tiempo)
    JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON ds.id_sede = hf.id_sede
    GROUP BY dti.semestre, ds.nombre_sede
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_ausentismo_finales
GO

-- vista 7
CREATE VIEW LOS_NORMALIZADORES.VW_BI_desvio_pagos
AS
    SELECT 
        dti.semestre,
        CAST(SUM(hp.cantidad_fuera_termino) * 100.0 / SUM(hp.cantidad_pagos) AS DECIMAL(18,2)) AS porcentaje_desvio_pagos
    FROM LOS_NORMALIZADORES.BI_hecho_pago hp
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hp.id_tiempo = dti.id_tiempo)
    GROUP BY dti.semestre
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_desvio_pagos
GO

-- vista 8 
CREATE VIEW LOS_NORMALIZADORES.VW_BI_morosidad_mensual
AS
    SELECT 
        dti.mes,
        CAST(SUM(hp.monto_adeudado)*100.0/SUM(hp.monto_esperado) AS DECIMAL(18,2)) AS tasa_morosidad_mensual
        FROM LOS_NORMALIZADORES.BI_hecho_pago hp
        JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hp.id_tiempo = dti.id_tiempo)
        GROUP BY dti.mes
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_morosidad_mensual
GO

-- vista 9
CREATE VIEW LOS_NORMALIZADORES.VW_BI_ingreso_categoria_curso
AS
    SELECT 
        TOP 3
        ds.nombre_sede,
        dti.anio,
        dc.descripcion_categoria,
        SUM(hp.monto_ingresos) AS total_ingresos
    FROM LOS_NORMALIZADORES.BI_hecho_pago hp
    JOIN LOS_NORMALIZADORES.BI_dimension_sede ds ON ds.id_sede = hp.id_sede
    JOIN LOS_NORMALIZADORES.BI_dimension_categoria_curso dc ON (hp.id_categoria = dc.id_categoria)
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dti ON (hp.id_tiempo = dti.id_tiempo)
    GROUP BY ds.nombre_sede, dti.anio, dc.descripcion_categoria
    ORDER BY SUM(hp.monto_ingresos) DESC
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_ingreso_categoria_curso
GO

-- vista 10
CREATE VIEW LOS_NORMALIZADORES.VW_BI_indice_satisfaccion
AS
    SELECT 
        dt.anio,
        s.nombre_sede,
        rep.descripcion AS rango_etario_profesor,
        CASE
            WHEN SUM(he.cantidad_satisfaccion) > 0 
            THEN CAST((
                (SUM(CASE WHEN bs.descripcion_bloque = 'Satisfechos' THEN he.cantidad_satisfaccion ELSE 0 END) * 100.0 / SUM(he.cantidad_satisfaccion)) -
                (SUM(CASE WHEN bs.descripcion_bloque = 'Insatisfechos' THEN he.cantidad_satisfaccion ELSE 0 END) * 100.0 / SUM(he.cantidad_satisfaccion)) 
                + 100) 
                / 2 AS DECIMAL(18,2))
            ELSE 0 END AS indice_satisfaccion
    FROM LOS_NORMALIZADORES.BI_hecho_encuesta he
    JOIN LOS_NORMALIZADORES.BI_dimension_rango_etario_profesores rep ON rep.id_rango_etario_profesor = he.id_rango_etario_profesor
    JOIN LOS_NORMALIZADORES.BI_dimension_bloque_de_satisfaccion bs ON bs.id_bloque_satisfaccion = he.id_bloque_satisfaccion
    JOIN LOS_NORMALIZADORES.BI_dimension_tiempo dt ON dt.id_tiempo = he.id_tiempo
    JOIN LOS_NORMALIZADORES.BI_dimension_sede s ON s.id_sede = he.id_sede
    GROUP BY dt.anio, s.nombre_sede, rep.descripcion
GO
SELECT * FROM LOS_NORMALIZADORES.VW_BI_indice_satisfaccion
GO