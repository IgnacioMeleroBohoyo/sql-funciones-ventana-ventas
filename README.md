# SQL: funciones ventana sobre ventas

Proyecto de práctica para dar el siguiente paso en SQL después de
`JOIN`/`GROUP BY`: las **funciones ventana**, que calculan sobre un
conjunto de filas sin agruparlas ni perder el detalle de cada fila.

El ejemplo es una tienda pequeña (vendedores, clientes y ventas) y las
preguntas son las típicas de un informe de ventas: quién vende más,
cómo va el acumulado de cada vendedor o cuál es la mejor venta de cada
categoría.

## Qué practica

- **`ROW_NUMBER`** para numerar las ventas de cada vendedor y, en una
  CTE, quedarse con la venta más alta de cada categoría.
- **`RANK` / `DENSE_RANK`** para clasificar vendedores por importe
  total, combinados con un `WITH` que primero agrupa.
- **Total acumulado** con `SUM(...) OVER (PARTITION BY ... ORDER BY ...)`.
- **`LAG`** para comparar cada venta con la anterior del mismo vendedor.
- **Media móvil** de las 3 últimas ventas con
  `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`.
- **Porcentaje sobre el total** de la categoría sin subconsultas.
- **`NTILE(4)`** para repartir clientes en cuartiles según lo gastado.

La diferencia clave frente a `GROUP BY`: la ventana mira las filas
vecinas pero cada venta sigue apareciendo en el resultado.

## Archivos

| Archivo | Contenido |
|---|---|
| `esquema.sql` | Tablas, claves, restricciones e índices |
| `datos.sql` | Datos de ejemplo ficticios (18 ventas) |
| `consultas.sql` | 8 consultas comentadas, de menor a mayor dificultad |

## Cómo ejecutarlo

Con SQLite (sin instalar servidor):

```bash
sqlite3 ventas.db < esquema.sql
sqlite3 ventas.db < datos.sql
sqlite3 -header -column ventas.db < consultas.sql
```

Las funciones ventana son SQL estándar: las mismas consultas funcionan
en PostgreSQL y en MySQL 8 (solo habría que quitar el `PRAGMA` inicial
del esquema y cambiar los tipos).

## Resultado de ejemplo

Clasificación de vendedores (consulta 2):

```text
vendedor    ventas  total    puesto_rank  puesto_dense
----------  ------  -------  -----------  ------------
Carla Ruiz  5       2851.49  1            1
Ana Torres  7       2690.79  2            2
Bruno Díaz  6       2616.88  3            3
```

## Tecnologías

SQL · SQLite · funciones ventana · CTE
