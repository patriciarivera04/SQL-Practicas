-- PRÁCTICA 6 | EJERCICIO 3
-- Base de datos: moviebig.db
-- Enunciado: Muestra title, runtime y vote_average de las películas que duran entre 90 y 100 minutos
-- (ambos incluidos) y tienen nota mayor que 8. Ordena por duración de mayor a menor y, a igual
-- duración, por título de la A a la Z.
-- Resultado esperado: 5 filas. Primera fila: Stiff Upper Lips | 99.0 | 10.0.

-- BETWEEN ya incluye el 90 y el 100; si empatan en duración, el segundo orden las pone por título.
SELECT title, runtime, vote_average
FROM movies
WHERE runtime BETWEEN 90 AND 100
  AND vote_average > 8
ORDER BY runtime DESC, title ASC;
