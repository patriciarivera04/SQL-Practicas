-- PRÁCTICA 4 | EJERCICIO 2
-- Añadir una nueva clasificación "calificacion" sobre las películas por su promedio de votación.
-- Inferiores a 5: "mala", entre 5 e inferiores a 7: "regular", y superiores a 7: "buena".
-- Mostrar cuántas películas hay en cada una de las calificaciones.


-- Creo primero la CTE para clasificar cada película con CASE y luego contarlas fuera.
-- Dejo las de vote_average = 7 en 'buena' con el ELSE para no dejar ninguna sin clasificar (tampoco hay nulos).
WITH clasificacion_peliculas AS (
    SELECT
        CASE
            WHEN vote_average < 5 THEN 'mala'
            WHEN vote_average >= 5 AND vote_average < 7 THEN 'regular'
            ELSE 'buena'
        END AS calificacion
    FROM movies
)
SELECT calificacion,
       COUNT(*) AS cantidad_peliculas
FROM clasificacion_peliculas
GROUP BY calificacion
ORDER BY cantidad_peliculas DESC;
