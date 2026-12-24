-- Funciones ventana: calcular sobre un conjunto de filas SIN agruparlas,
-- a diferencia de GROUP BY. La clave es OVER (PARTITION BY ... ORDER BY ...).

-- 1. ROW_NUMBER: numerar las ventas de cada vendedor en orden de fecha.
SELECT v.nombre AS vendedor, ve.fecha, ve.categoria, ve.importe,
       ROW_NUMBER() OVER (PARTITION BY ve.vendedor_id ORDER BY ve.fecha) AS num_venta
FROM ventas ve
JOIN vendedores v ON v.id = ve.vendedor_id
ORDER BY vendedor, num_venta;

-- 2. RANK y DENSE_RANK: clasificación de vendedores por importe total.
--    Con CTE (WITH) primero se agrupa y después se clasifica el resultado.
WITH totales AS (
    SELECT vendedor_id, SUM(importe) AS total, COUNT(*) AS ventas
    FROM ventas
    GROUP BY vendedor_id
)
SELECT v.nombre AS vendedor, t.ventas, ROUND(t.total, 2) AS total,
       RANK()       OVER (ORDER BY t.total DESC) AS puesto_rank,
       DENSE_RANK() OVER (ORDER BY t.total DESC) AS puesto_dense
FROM totales t
JOIN vendedores v ON v.id = t.vendedor_id
ORDER BY t.total DESC;

-- 3. Total acumulado de cada vendedor venta a venta.
SELECT v.nombre AS vendedor, ve.fecha, ve.importe,
       ROUND(SUM(ve.importe) OVER (
           PARTITION BY ve.vendedor_id ORDER BY ve.fecha
       ), 2) AS acumulado
FROM ventas ve
JOIN vendedores v ON v.id = ve.vendedor_id
ORDER BY vendedor, ve.fecha;

-- 4. LAG: diferencia frente a la venta anterior del mismo vendedor
--    (NULL en la primera, porque no hay anterior).
SELECT v.nombre AS vendedor, ve.fecha, ve.importe,
       LAG(ve.importe) OVER (PARTITION BY ve.vendedor_id ORDER BY ve.fecha) AS anterior,
       ROUND(ve.importe - LAG(ve.importe) OVER (
           PARTITION BY ve.vendedor_id ORDER BY ve.fecha
       ), 2) AS diferencia
FROM ventas ve
JOIN vendedores v ON v.id = ve.vendedor_id
ORDER BY vendedor, ve.fecha;

-- 5. Media móvil de las 3 últimas ventas de cada vendedor
--    (ROWS BETWEEN define el marco de la ventana).
SELECT v.nombre AS vendedor, ve.fecha, ve.importe,
       ROUND(AVG(ve.importe) OVER (
           PARTITION BY ve.vendedor_id ORDER BY ve.fecha
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ), 2) AS media_3_ultimas
FROM ventas ve
JOIN vendedores v ON v.id = ve.vendedor_id
ORDER BY vendedor, ve.fecha;

-- 6. Peso de cada venta dentro de su categoría, en porcentaje.
SELECT ve.categoria, ve.fecha, ve.importe,
       ROUND(100.0 * ve.importe / SUM(ve.importe) OVER (
           PARTITION BY ve.categoria
       ), 1) AS pct_categoria
FROM ventas ve
ORDER BY ve.categoria, ve.importe DESC;

-- 7. La venta más alta de cada categoría (patrón típico: numerar en una
--    CTE y quedarse con el número 1).
WITH numeradas AS (
    SELECT ve.*,
           ROW_NUMBER() OVER (
               PARTITION BY ve.categoria ORDER BY ve.importe DESC
           ) AS puesto
    FROM ventas ve
)
SELECT n.categoria, n.fecha, n.importe, v.nombre AS vendedor, c.nombre AS cliente
FROM numeradas n
JOIN vendedores v ON v.id = n.vendedor_id
JOIN clientes c ON c.id = n.cliente_id
WHERE n.puesto = 1
ORDER BY n.categoria;

-- 8. NTILE: repartir a los clientes en cuartiles según lo gastado.
WITH gasto AS (
    SELECT cliente_id, SUM(importe) AS total
    FROM ventas
    GROUP BY cliente_id
)
SELECT c.nombre AS cliente, ROUND(g.total, 2) AS total_gastado,
       NTILE(4) OVER (ORDER BY g.total DESC) AS cuartil
FROM gasto g
JOIN clientes c ON c.id = g.cliente_id
ORDER BY g.total DESC;
