-- PRÁCTICA 6 | EJERCICIO 7
-- Base de datos: moviebig.db
-- Enunciado: Genera una ficha de las películas de las sagas de El Señor de los Anillos y El Hobbit
-- (título que empieza por 'The Lord of the Rings' o por 'The Hobbit'). Columna ficha: el título en
-- mayúsculas seguido del año entre paréntesis, por ejemplo THE HOBBIT: AN UNEXPECTED JOURNEY (2012).
-- Añade vote_average y ordena por fecha de estreno.
-- Resultado esperado: 6 filas. Primera fila: THE LORD OF THE RINGS: THE FELLOWSHIP OF THE RING (2001) | 8.0.

-- Uso || en vez de CONCAT porque en mi versión de SQLite (3.42) CONCAT no existe.
-- Con SUBSTR(release_date, 1, 4) saco solo el año de la fecha.
SELECT UPPER(title) || ' (' || SUBSTR(release_date, 1, 4) || ')' AS ficha,
       vote_average
FROM movies
WHERE (title LIKE 'The Lord of the Rings%'
    OR title LIKE 'The Hobbit%')
ORDER BY release_date ASC;
