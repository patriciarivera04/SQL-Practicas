-- PRÁCTICA 4 | EJERCICIO 1
-- ¿Cuál es la película con más alto presupuesto?
-- Mostrar el título, el presupuesto, los ingresos, la fecha de lanzamiento y el promedio de votación.


-- Uso una subconsulta en el WHERE para sacar primero el presupuesto máximo
-- y así compararlo con todas las películas (por si hubiera algún empate).
SELECT title,
       budget,
       revenue,
       release_date,
       vote_average
FROM movies
WHERE budget = (SELECT MAX(budget) FROM movies);
