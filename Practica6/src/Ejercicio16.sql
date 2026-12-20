-- PRÁCTICA 6 | EJERCICIO 16
-- Base de datos: world.db
-- Enunciado: Para los países de Sudamérica (continent = 'South America'), muestra el nombre, el número
-- de ciudades registradas en city y el número de idiomas registrados en countrylanguage. Incluye solo
-- países con datos en ambas tablas y ordénalos por número de ciudades de mayor a menor.
-- Resultado esperado: 14 filas. Primera fila: Brazil | 250 | 5.

-- Uso dos CTE separadas porque si hiciera JOIN directo de city y countrylanguage se duplicarían filas
-- y los COUNT saldrían mal. Así cuento primero por país y luego uno con INNER JOIN.
WITH ciudades_pais AS (
    SELECT countrycode, COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas_pais AS (
    SELECT countrycode, COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT co.name,
       ci.num_ciudades,
       id.num_idiomas
FROM country co
INNER JOIN ciudades_pais ci
    ON co.code = ci.countrycode
INNER JOIN idiomas_pais id
    ON co.code = id.countrycode
WHERE co.continent = 'South America'
ORDER BY ci.num_ciudades DESC;
