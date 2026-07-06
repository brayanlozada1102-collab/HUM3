-- =====================================================================
-- PROYECTO: Sistema de Gestión Académica Universitaria
-- Base de datos: gestion_academica_universidad
-- Motor: PostgreSQL 13+
-- Contenido: DDL, DML, DQL (JOIN/GROUP BY/HAVING/subconsultas),
--            ALTER TABLE, ON DELETE, VIEW, DCL (GRANT/REVOKE) y TCL
--            (BEGIN/SAVEPOINT/ROLLBACK/COMMIT)
--
-- Cómo ejecutar:
--   psql -U postgres -f gestion_academica_universidad.sql
-- El script crea la base de datos y se conecta a ella automáticamente
-- mediante el meta-comando \c (funciona en psql; si usas pgAdmin u otro
-- cliente, ejecuta primero el bloque de creación de BD y luego conéctate
-- manualmente a gestion_academica_universidad antes de correr el resto).
-- =====================================================================

-- =====================================================================
-- TASK 1: DISEÑO INICIAL Y CREACIÓN DE LA BASE DE DATOS
-- Base de datos: gestion_academica_universidad
-- Motor: PostgreSQL
-- =====================================================================

-- Ejecutar esta primera parte conectado a una BD existente (ej: postgres)
DROP DATABASE IF EXISTS gestion_academica_universidad;
CREATE DATABASE gestion_academica_universidad
    WITH ENCODING 'UTF8';

-- A partir de aquí, conectarse a la base recién creada:
\c gestion_academica_universidad

-- ---------------------------------------------------------------------
-- Tabla: estudiantes
-- ---------------------------------------------------------------------
CREATE TABLE estudiantes (
    id_estudiante       SERIAL PRIMARY KEY,
    nombre_completo     VARCHAR(150) NOT NULL,
    correo_electronico  VARCHAR(150) NOT NULL UNIQUE,
    genero              CHAR(1) CHECK (genero IN ('M', 'F', 'O')),
    identificacion      VARCHAR(20) NOT NULL UNIQUE,
    carrera             VARCHAR(100) NOT NULL,
    fecha_nacimiento    DATE NOT NULL,
    fecha_ingreso       DATE NOT NULL,
    CONSTRAINT chk_fecha_ingreso CHECK (fecha_ingreso >= fecha_nacimiento)
);

-- ---------------------------------------------------------------------
-- Tabla: docentes
-- ---------------------------------------------------------------------
CREATE TABLE docentes (
    id_docente               SERIAL PRIMARY KEY,
    nombre_completo          VARCHAR(150) NOT NULL,
    correo_institucional     VARCHAR(150) NOT NULL UNIQUE,
    departamento_academico   VARCHAR(100) NOT NULL,
    anios_experiencia        INTEGER NOT NULL CHECK (anios_experiencia >= 0)
);

-- ---------------------------------------------------------------------
-- Tabla: cursos
-- ---------------------------------------------------------------------
CREATE TABLE cursos (
    id_curso     SERIAL PRIMARY KEY,
    nombre       VARCHAR(150) NOT NULL,
    codigo       VARCHAR(20) NOT NULL UNIQUE,
    creditos     INTEGER NOT NULL CHECK (creditos > 0),
    semestre     INTEGER NOT NULL CHECK (semestre BETWEEN 1 AND 10),
    id_docente   INTEGER REFERENCES docentes(id_docente)
                 ON DELETE SET NULL
                 ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Tabla: inscripciones
-- ---------------------------------------------------------------------
CREATE TABLE inscripciones (
    id_inscripcion       SERIAL PRIMARY KEY,
    id_estudiante        INTEGER NOT NULL REFERENCES estudiantes(id_estudiante)
                         ON DELETE CASCADE
                         ON UPDATE CASCADE,
    id_curso             INTEGER NOT NULL REFERENCES cursos(id_curso)
                         ON DELETE CASCADE
                         ON UPDATE CASCADE,
    fecha_inscripcion    DATE NOT NULL,
    calificacion_final   NUMERIC(3,1) CHECK (calificacion_final BETWEEN 0.0 AND 5.0),
    CONSTRAINT uq_estudiante_curso UNIQUE (id_estudiante, id_curso)
);

-- Índices de apoyo para JOINs frecuentes
CREATE INDEX idx_inscripciones_estudiante ON inscripciones(id_estudiante);
CREATE INDEX idx_inscripciones_curso ON inscripciones(id_curso);
CREATE INDEX idx_cursos_docente ON cursos(id_docente);
-- =====================================================================
-- TASK 2: INSERCIÓN DE DATOS DE EJEMPLO
-- =====================================================================

-- ---------------------------------------------------------------------
-- 5 estudiantes
-- ---------------------------------------------------------------------
INSERT INTO estudiantes (nombre_completo, correo_electronico, genero, identificacion, carrera, fecha_nacimiento, fecha_ingreso) VALUES
('Laura Gómez Restrepo',   'laura.gomez@uni.edu.co',   'F', 'CC1001', 'Ingeniería de Sistemas', '2001-03-12', '2019-08-01'),
('Santiago Pérez López',   'santiago.perez@uni.edu.co','M', 'CC1002', 'Ingeniería de Sistemas', '2000-11-05', '2018-08-01'),
('Valentina Ríos Ortiz',   'valentina.rios@uni.edu.co','F', 'CC1003', 'Administración de Empresas', '2002-01-20', '2020-01-15'),
('Juan David Torres',      'juan.torres@uni.edu.co',   'M', 'CC1004', 'Contaduría Pública', '2001-07-09', '2019-01-15'),
('Mariana Castaño Vélez',  'mariana.castano@uni.edu.co','F','CC1005', 'Ingeniería de Sistemas', '2003-05-30', '2021-08-01');

-- ---------------------------------------------------------------------
-- 3 docentes
-- ---------------------------------------------------------------------
INSERT INTO docentes (nombre_completo, correo_institucional, departamento_academico, anios_experiencia) VALUES
('Dr. Carlos Andrés Mejía',  'carlos.mejia@uni.edu.co',  'Ingeniería', 8),
('Dra. Patricia Duque Salazar','patricia.duque@uni.edu.co','Administración', 3),
('Dr. Fernando Álvarez Ruiz', 'fernando.alvarez@uni.edu.co','Contaduría', 12);

-- ---------------------------------------------------------------------
-- 4 cursos
-- ---------------------------------------------------------------------
INSERT INTO cursos (nombre, codigo, creditos, semestre, id_docente) VALUES
('Bases de Datos I',        'ISW-301', 4, 3, 1),  -- Carlos Mejía (8 años)
('Programación Orientada a Objetos', 'ISW-201', 4, 2, 1), -- Carlos Mejía
('Fundamentos de Administración', 'ADM-101', 3, 1, 2), -- Patricia Duque
('Contabilidad Financiera',  'CNT-401', 3, 4, 3);  -- Fernando Álvarez (12 años)

-- ---------------------------------------------------------------------
-- 8 inscripciones distribuidas entre estudiantes y cursos
-- ---------------------------------------------------------------------
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion, calificacion_final) VALUES
(1, 1, '2024-01-20', 4.5),  -- Laura       - Bases de Datos I
(1, 2, '2024-01-20', 4.0),  -- Laura       - POO
(2, 1, '2024-01-21', 3.8),  -- Santiago    - Bases de Datos I
(2, 3, '2024-01-21', 4.2),  -- Santiago    - Fundamentos de Administración
(3, 3, '2024-01-22', 4.8),  -- Valentina   - Fundamentos de Administración
(4, 4, '2024-01-22', 3.5),  -- Juan David  - Contabilidad Financiera
(5, 1, '2024-01-23', 4.9),  -- Mariana     - Bases de Datos I
(5, 2, '2024-01-23', 4.6);  -- Mariana     - POO
-- =====================================================================
-- TASK 3: CONSULTAS BÁSICAS Y MANIPULACIÓN
-- =====================================================================

-- ---------------------------------------------------------------------
-- 3.1 Listar todos los estudiantes con sus inscripciones y cursos (JOIN)
-- ---------------------------------------------------------------------
SELECT
    e.id_estudiante,
    e.nombre_completo,
    c.nombre        AS curso,
    c.codigo        AS codigo_curso,
    i.fecha_inscripcion,
    i.calificacion_final
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
JOIN cursos c        ON c.id_curso = i.id_curso
ORDER BY e.id_estudiante, c.nombre;

-- ---------------------------------------------------------------------
-- 3.2 Cursos dictados por docentes con más de 5 años de experiencia
-- ---------------------------------------------------------------------
SELECT
    c.nombre        AS curso,
    c.codigo,
    d.nombre_completo AS docente,
    d.anios_experiencia
FROM cursos c
JOIN docentes d ON d.id_docente = c.id_docente
WHERE d.anios_experiencia > 5
ORDER BY d.anios_experiencia DESC;

-- ---------------------------------------------------------------------
-- 3.3 Promedio de calificaciones por curso (GROUP BY + AVG)
-- ---------------------------------------------------------------------
SELECT
    c.id_curso,
    c.nombre        AS curso,
    ROUND(AVG(i.calificacion_final), 2) AS promedio_curso
FROM cursos c
JOIN inscripciones i ON i.id_curso = c.id_curso
GROUP BY c.id_curso, c.nombre
ORDER BY promedio_curso DESC;

-- ---------------------------------------------------------------------
-- 3.4 Estudiantes inscritos en más de un curso (HAVING COUNT(*) > 1)
-- ---------------------------------------------------------------------
SELECT
    e.id_estudiante,
    e.nombre_completo,
    COUNT(i.id_curso) AS total_cursos
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
GROUP BY e.id_estudiante, e.nombre_completo
HAVING COUNT(i.id_curso) > 1
ORDER BY total_cursos DESC;

-- ---------------------------------------------------------------------
-- 3.5 ALTER TABLE: agregar columna estado_academico a estudiantes
-- ---------------------------------------------------------------------
ALTER TABLE estudiantes
    ADD COLUMN estado_academico VARCHAR(20) NOT NULL DEFAULT 'activo'
    CHECK (estado_academico IN ('activo', 'inactivo', 'graduado', 'retirado'));

-- Verificación
SELECT id_estudiante, nombre_completo, estado_academico FROM estudiantes;

-- ---------------------------------------------------------------------
-- 3.6 Eliminar un docente y observar el efecto en cursos (ON DELETE)
-- La FK cursos.id_docente fue definida con ON DELETE SET NULL,
-- por lo tanto al eliminar al docente, sus cursos NO se eliminan:
-- solo queda id_docente = NULL (curso "sin docente asignado").
-- ---------------------------------------------------------------------

-- Estado ANTES de eliminar (docente 2 = Patricia Duque dicta ADM-101)
SELECT id_curso, nombre, codigo, id_docente FROM cursos WHERE id_docente = 2;

-- Eliminamos al docente
DELETE FROM docentes WHERE id_docente = 2;

-- Estado DESPUÉS: el curso persiste, pero id_docente quedó en NULL
SELECT id_curso, nombre, codigo, id_docente
FROM cursos
WHERE id_curso = (SELECT id_curso FROM cursos WHERE codigo = 'ADM-101');

-- ---------------------------------------------------------------------
-- 3.7 Cursos con más de 2 estudiantes inscritos (GROUP BY + COUNT + HAVING)
-- ---------------------------------------------------------------------
SELECT
    c.id_curso,
    c.nombre AS curso,
    COUNT(i.id_estudiante) AS total_estudiantes
FROM cursos c
JOIN inscripciones i ON i.id_curso = c.id_curso
GROUP BY c.id_curso, c.nombre
HAVING COUNT(i.id_estudiante) > 2
ORDER BY total_estudiantes DESC;
-- =====================================================================
-- TASK 4: SUBCONSULTAS Y FUNCIONES
-- =====================================================================

-- ---------------------------------------------------------------------
-- 4.1 Estudiantes cuya calificación promedio sea > promedio general
--     (AVG() + subconsulta)
-- ---------------------------------------------------------------------
SELECT
    e.id_estudiante,
    e.nombre_completo,
    ROUND(AVG(i.calificacion_final), 2) AS promedio_estudiante
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
GROUP BY e.id_estudiante, e.nombre_completo
HAVING AVG(i.calificacion_final) > (
    SELECT AVG(calificacion_final) FROM inscripciones
)
ORDER BY promedio_estudiante DESC;

-- ---------------------------------------------------------------------
-- 4.2 Nombres de carreras con estudiantes inscritos en cursos
--     del semestre >= 2 (usando IN)
-- ---------------------------------------------------------------------
SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE e.id_estudiante IN (
    SELECT i.id_estudiante
    FROM inscripciones i
    JOIN cursos c ON c.id_curso = i.id_curso
    WHERE c.semestre >= 2
);

-- Misma consulta usando EXISTS (equivalente)
SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE EXISTS (
    SELECT 1
    FROM inscripciones i
    JOIN cursos c ON c.id_curso = i.id_curso
    WHERE c.semestre >= 2
      AND i.id_estudiante = e.id_estudiante
);

-- ---------------------------------------------------------------------
-- 4.3 Indicadores generales con ROUND, SUM, MAX, MIN, COUNT
-- ---------------------------------------------------------------------
SELECT
    COUNT(*)                              AS total_inscripciones,
    COUNT(DISTINCT id_estudiante)         AS total_estudiantes_inscritos,
    ROUND(AVG(calificacion_final), 2)     AS promedio_general,
    MAX(calificacion_final)               AS calificacion_maxima,
    MIN(calificacion_final)               AS calificacion_minima,
    SUM(calificacion_final)               AS suma_calificaciones
FROM inscripciones;

-- Indicador adicional: créditos totales matriculados por estudiante
SELECT
    e.id_estudiante,
    e.nombre_completo,
    SUM(c.creditos)  AS creditos_totales,
    COUNT(c.id_curso) AS cursos_matriculados
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
JOIN cursos c         ON c.id_curso = i.id_curso
GROUP BY e.id_estudiante, e.nombre_completo
ORDER BY creditos_totales DESC;
-- =====================================================================
-- TASK 5: CREACIÓN DE VISTA
-- =====================================================================

CREATE OR REPLACE VIEW vista_historial_academico AS
SELECT
    e.nombre_completo   AS nombre_estudiante,
    c.nombre            AS nombre_curso,
    d.nombre_completo   AS nombre_docente,
    c.semestre,
    i.calificacion_final
FROM inscripciones i
JOIN estudiantes e   ON e.id_estudiante = i.id_estudiante
JOIN cursos c        ON c.id_curso = i.id_curso
LEFT JOIN docentes d ON d.id_docente = c.id_docente;

-- Consultar la vista
SELECT * FROM vista_historial_academico
ORDER BY nombre_estudiante, semestre;
-- =====================================================================
-- TASK 6: CONTROL DE ACCESO (DCL) Y TRANSACCIONES (TCL)
-- =====================================================================

-- ---------------------------------------------------------------------
-- 6.1 Crear el rol revisor_academico y otorgar permisos de solo lectura
--     sobre la vista vista_historial_academico
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS revisor_academico;
CREATE ROLE revisor_academico LOGIN PASSWORD 'Revisor#2024';

-- Permitir conexión y acceso al esquema
GRANT CONNECT ON DATABASE gestion_academica_universidad TO revisor_academico;
GRANT USAGE ON SCHEMA public TO revisor_academico;

-- Solo lectura sobre la vista de historial académico
GRANT SELECT ON vista_historial_academico TO revisor_academico;

-- ---------------------------------------------------------------------
-- 6.2 Revocar permisos de modificación de datos en inscripciones
--     (nos aseguramos de que el rol NO pueda insertar/actualizar/borrar)
-- ---------------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON inscripciones FROM revisor_academico;

-- Verificación de privilegios efectivos del rol
SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee = 'revisor_academico'
ORDER BY table_name, privilege_type;

-- ---------------------------------------------------------------------
-- 6.3 Simulación de actualización de calificaciones con
--     BEGIN, SAVEPOINT, ROLLBACK y COMMIT
-- ---------------------------------------------------------------------

-- Estado inicial de la calificación a modificar
SELECT id_inscripcion, id_estudiante, id_curso, calificacion_final
FROM inscripciones
WHERE id_inscripcion = 1;

BEGIN;

    -- Cambio 1: actualizar calificación de la inscripción 1
    UPDATE inscripciones
    SET calificacion_final = 5.0
    WHERE id_inscripcion = 1;

    SAVEPOINT antes_de_cambio_2;

    -- Cambio 2 (erróneo, ej. calificación fuera de rango lógico de negocio
    -- aunque válida para el CHECK, se decide revertir solo este paso)
    UPDATE inscripciones
    SET calificacion_final = 4.9
    WHERE id_inscripcion = 2;

    -- Nos arrepentimos SOLO del cambio 2: volvemos al savepoint
    ROLLBACK TO SAVEPOINT antes_de_cambio_2;

    -- El cambio 1 se mantiene, el cambio 2 fue revertido
    COMMIT;

-- Verificación final: la inscripción 1 quedó en 5.0,
-- la inscripción 2 conserva su calificación original (4.2)
SELECT id_inscripcion, id_estudiante, id_curso, calificacion_final
FROM inscripciones
WHERE id_inscripcion IN (1, 2)
ORDER BY id_inscripcion;
