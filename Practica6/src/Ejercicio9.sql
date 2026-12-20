-- PRÁCTICA 6 | EJERCICIO 9
-- Base de datos: world.db
-- Enunciado: Para cada país de la tabla city (countrycode), muestra el número de ciudades registradas
-- y la población total de esas ciudades. Solo países con más de 100 ciudades, ordenados por número
-- de ciudades de mayor a menor.
-- Resultado esperado: 8 filas. Primera fila: CHN | 363 | 175953614.

SELECT countrycode,
       COUNT(*) AS ciudades,
       SUM(population) AS poblacion_total
FROM city
GROUP BY countrycode
HAVING COUNT(*) > 100
ORDER BY ciudades DESC;
