-- PRÁCTICA 6 | EJERCICIO 14
-- Base de datos: world.db
-- Enunciado: Muestra el nombre y la población de los países cuya población supera la población media
-- de todos los países, de mayor a menor población.
-- Resultado esperado: 38 filas. Primera fila: China | 1277558000.

-- Uso una subconsulta escalar en el WHERE para sacar la media global y comparar cada país con ella.
SELECT name, population
FROM country
WHERE population > (SELECT AVG(population) FROM country)
ORDER BY population DESC;
