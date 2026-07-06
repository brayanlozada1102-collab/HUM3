-- =========================================================
-- Modelo relacional normalizado (3FN)
-- Taller de Normalización - Reto "Del caos a una Base de Datos Relacional"
-- Motor objetivo: PostgreSQL (compatible con Supabase)
-- =========================================================

-- Limpieza previa (opcional, útil en entornos de prueba)
DROP TABLE IF EXISTS detalle CASCADE;
DROP TABLE IF EXISTS orden CASCADE;
DROP TABLE IF EXISTS item CASCADE;
DROP TABLE IF EXISTS sede CASCADE;
DROP TABLE IF EXISTS organizacion CASCADE;
DROP TABLE IF EXISTS ciudad CASCADE;
DROP TABLE IF EXISTS locacion CASCADE;
DROP TABLE IF EXISTS contacto CASCADE;
DROP TABLE IF EXISTS categoria CASCADE;
DROP TABLE IF EXISTS operacion CASCADE;

-- =========================================================
-- 1. Catálogos base
-- =========================================================

CREATE TABLE organizacion (
    id_organizacion SERIAL PRIMARY KEY,
    nombre           VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE ciudad (
    id_ciudad SERIAL PRIMARY KEY,
    nombre    VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE locacion (
    id_locacion SERIAL PRIMARY KEY,
    nombre      VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE contacto (
    id_contacto SERIAL PRIMARY KEY,
    nombre      VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nombre       VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE operacion (
    id_operacion SERIAL PRIMARY KEY,
    nombre       VARCHAR(60) NOT NULL UNIQUE
);

-- =========================================================
-- 2. Entidades intermedias
-- =========================================================

CREATE TABLE item (
    id_item      SERIAL PRIMARY KEY,
    nombre       VARCHAR(120) NOT NULL UNIQUE,
    id_categoria INTEGER NOT NULL REFERENCES categoria(id_categoria),
    precio       NUMERIC(12,2)          -- precio de referencia/catálogo (opcional)
);

CREATE TABLE sede (
    id_sede         SERIAL PRIMARY KEY,
    id_organizacion INTEGER NOT NULL REFERENCES organizacion(id_organizacion),
    id_ciudad       INTEGER NOT NULL REFERENCES ciudad(id_ciudad),
    id_locacion     INTEGER NOT NULL REFERENCES locacion(id_locacion),
    UNIQUE (id_organizacion, id_ciudad, id_locacion)
);

-- =========================================================
-- 3. Tablas transaccionales
-- =========================================================

CREATE TABLE orden (
    id_orden    SERIAL PRIMARY KEY,
    referencia  VARCHAR(20) NOT NULL UNIQUE,   -- ej. REF1001
    fecha       DATE NOT NULL,
    id_sede     INTEGER NOT NULL REFERENCES sede(id_sede),
    id_contacto INTEGER NOT NULL REFERENCES contacto(id_contacto)
);

CREATE TABLE detalle (
    id_detalle     SERIAL PRIMARY KEY,
    id_orden       INTEGER NOT NULL REFERENCES orden(id_orden) ON DELETE CASCADE,
    id_item        INTEGER NOT NULL REFERENCES item(id_item),
    id_operacion   INTEGER NOT NULL REFERENCES operacion(id_operacion),
    cantidad       INTEGER NOT NULL CHECK (cantidad > 0),
    valor_unitario NUMERIC(12,2) NOT NULL CHECK (valor_unitario >= 0),
    total          NUMERIC(14,2) GENERATED ALWAYS AS (cantidad * valor_unitario) STORED
);

-- =========================================================
-- Índices recomendados para las llaves foráneas más consultadas
-- =========================================================
CREATE INDEX idx_sede_organizacion ON sede(id_organizacion);
CREATE INDEX idx_sede_ciudad       ON sede(id_ciudad);
CREATE INDEX idx_sede_locacion     ON sede(id_locacion);
CREATE INDEX idx_orden_sede        ON orden(id_sede);
CREATE INDEX idx_orden_contacto    ON orden(id_contacto);
CREATE INDEX idx_detalle_orden     ON detalle(id_orden);
CREATE INDEX idx_detalle_item      ON detalle(id_item);
CREATE INDEX idx_item_categoria    ON item(id_categoria);
