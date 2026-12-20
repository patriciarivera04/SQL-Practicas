-- PRÁCTICA 6 | EJERCICIO 17
-- Base de datos: crash.db
-- Enunciado: Clasifica cada accidente en 'Sin datos' (aboard nulo o 0), 'Sin supervivientes'
-- (fatalities igual a aboard) o 'Con supervivientes' (el resto). Cuenta los accidentes de cada
-- categoría, de más a menos.
-- Resultado esperado: 3 filas. Primera fila: Sin supervivientes | 3512.

-- Pongo primero el WHEN de 'Sin datos' para que si aboard es 0 o NULL no lo compare con fatalities.
-- Uso subconsulta en el FROM (con alias sub) para agrupar después por la categoría creada.
SELECT categoria,
       COUNT(*) AS accidentes
FROM (
    SELECT CASE
               WHEN aboard IS NULL OR aboard = 0 THEN 'Sin datos'
               WHEN fatalities = aboard THEN 'Sin supervivientes'
               ELSE 'Con supervivientes'
           END AS categoria
    FROM crash
) sub
GROUP BY categoria
ORDER BY accidentes DESC;
