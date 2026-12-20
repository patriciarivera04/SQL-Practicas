-- PRÁCTICA 6 | EJERCICIO 10
-- Base de datos: world.db
-- Enunciado: Muestra el nombre de la ciudad, el nombre de su país y su población para las ciudades
-- de más de 8.000.000 de habitantes, de mayor a menor población. Necesitas unir city y country.
-- Resultado esperado: 10 filas. Primera fila: Mumbai (Bombay) | India | 10500000.

-- Uso alias (ci y co) para no liarme con las columnas name y population que existen en ambas tablas.
SELECT ci.name AS ciudad,
       co.name AS pais,
       ci.population
FROM city ci
INNER JOIN country co
    ON ci.countrycode = co.code
WHERE ci.population > 8000000
ORDER BY ci.population DESC;
