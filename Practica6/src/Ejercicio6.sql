-- PRÁCTICA 6 | EJERCICIO 6
-- Base de datos: world.db
-- Enunciado: Muestra name y continent de los países de Oceanía (continent = 'Oceania') que no tienen
-- año de independencia (indepyear), ordenados por nombre.
-- Resultado esperado: 14 filas. Primera fila: American Samoa | Oceania.

-- Para comprobar nulos hay que usar IS NULL porque con '= NULL' no funciona en SQL.
SELECT name, continent
FROM country
WHERE continent = 'Oceania'
  AND indepyear IS NULL
ORDER BY name ASC;
