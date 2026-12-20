-- PRÁCTICA 6 | EJERCICIO 5
-- Base de datos: crash.db
-- Enunciado: Muestra operator, fatalities y location de los accidentes de operadores cuyo nombre
-- empieza por 'Air' y con al menos 100 fallecidos. Ordénalos de más a menos fallecidos.
-- Resultado esperado: 12 filas. Primera fila: Air India | 329 | AtlantiOcean, 110 miles West of Ireland.

SELECT operator, fatalities, location
FROM crash
WHERE operator LIKE 'Air%'
  AND fatalities >= 100
ORDER BY fatalities DESC;
