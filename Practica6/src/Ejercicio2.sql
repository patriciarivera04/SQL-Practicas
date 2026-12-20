-- PRÁCTICA 6 | EJERCICIO 2
-- Base de datos: world.db
-- Enunciado: Lista, sin repetidos, las regiones (region) de los países de África (continent = 'Africa'),
-- ordenadas alfabéticamente.
-- Resultado esperado: 5 filas. Primera fila: Central Africa.

SELECT DISTINCT region
FROM country
WHERE continent = 'Africa'
ORDER BY region ASC;
