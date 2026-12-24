-- Datos de ejemplo ficticios: 3 vendedores, 4 clientes, 3 categorías.
INSERT INTO vendedores (id, nombre) VALUES
    (1, 'Ana Torres'), (2, 'Bruno Díaz'), (3, 'Carla Ruiz');

INSERT INTO clientes (id, nombre) VALUES
    (1, 'Lucía Martín'), (2, 'Pablo Ruiz'), (3, 'Carmen Ortiz'), (4, 'Hugo Serrano');

INSERT INTO ventas (id, vendedor_id, cliente_id, categoria, fecha, importe) VALUES
    ( 1, 1, 1, 'Portátiles',  '2026-09-03', 899.00),
    ( 2, 2, 2, 'Móviles',     '2026-09-05', 349.99),
    ( 3, 1, 3, 'Accesorios',  '2026-09-12',  59.90),
    ( 4, 3, 4, 'Portátiles',  '2026-09-18', 749.00),
    ( 5, 2, 1, 'Accesorios',  '2026-09-25',  39.99),
    ( 6, 1, 2, 'Móviles',     '2026-10-02', 499.00),
    ( 7, 3, 3, 'Móviles',     '2026-10-09', 429.50),
    ( 8, 2, 4, 'Portátiles',  '2026-10-16', 999.00),
    ( 9, 1, 1, 'Accesorios',  '2026-10-23',  89.90),
    (10, 3, 2, 'Accesorios',  '2026-10-30',  24.99),
    (11, 2, 3, 'Móviles',     '2026-11-06', 379.00),
    (12, 1, 4, 'Portátiles',  '2026-11-13', 649.00),
    (13, 3, 1, 'Móviles',     '2026-11-20', 549.00),
    (14, 2, 2, 'Accesorios',  '2026-11-27',  49.90),
    (15, 1, 3, 'Móviles',     '2026-12-04', 459.00),
    (16, 3, 4, 'Portátiles',  '2026-12-11', 1099.00),
    (17, 2, 1, 'Portátiles',  '2026-12-15', 799.00),
    (18, 1, 2, 'Accesorios',  '2026-12-19',  34.99);
