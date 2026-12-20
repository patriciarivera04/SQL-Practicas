-- PRÁCTICA 6 | EJERCICIO 1
-- Base de datos: world.db
-- Enunciado: Muestra el nombre y la población de los países de Europa (continent = 'Europe'),
-- de mayor a menor población.
-- Resultado esperado: 46 filas. Primera fila: Russian Federation | 146934000.

SELECT name, population
FROM country
WHERE continent = 'Europe'
ORDER BY population DESC;
