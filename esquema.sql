-- Esquema de práctica: ventas de una tienda pequeña.
-- SQL estándar (probado en SQLite; en PostgreSQL/MySQL 8 las funciones
-- ventana de consultas.sql funcionan igual).
PRAGMA foreign_keys = ON;

CREATE TABLE vendedores (
    id     INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL UNIQUE
);

CREATE TABLE clientes (
    id     INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL UNIQUE
);

CREATE TABLE ventas (
    id          INTEGER PRIMARY KEY,
    vendedor_id INTEGER NOT NULL REFERENCES vendedores(id),
    cliente_id  INTEGER NOT NULL REFERENCES clientes(id),
    categoria   TEXT NOT NULL,
    fecha       TEXT NOT NULL,              -- ISO: AAAA-MM-DD
    importe     REAL NOT NULL CHECK (importe > 0)
);

CREATE INDEX idx_ventas_vendedor_fecha ON ventas (vendedor_id, fecha);
CREATE INDEX idx_ventas_categoria ON ventas (categoria);
