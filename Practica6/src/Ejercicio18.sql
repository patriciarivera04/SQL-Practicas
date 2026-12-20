-- PRÁCTICA 6 | EJERCICIO 18
-- Base de datos: crash.db
-- Enunciado: Para los operadores con nombre informado y al menos 30 accidentes, muestra operator,
-- el número de accidentes y la media de fallecidos por accidente con 1 decimal (media_muertos).
-- Ordénalos de mayor a menor media.
-- Resultado esperado: 17 filas. Primera fila: Aeroflot | 179 | 40.0.

-- Filtro los operadores nulos en WHERE antes de agrupar, y el mínimo de 30 accidentes va en HAVING.
SELECT operator,
       COUNT(*) AS accidentes,
       ROUND(AVG(fatalities), 1) AS media_muertos
FROM crash
WHERE operator IS NOT NULL
GROUP BY operator
HAVING COUNT(*) >= 30
ORDER BY media_muertos DESC;
