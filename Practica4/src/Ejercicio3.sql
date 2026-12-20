-- PRÁCTICA 4 | EJERCICIO 3
-- Encontrar las películas con votación superior al promedio de su idioma original.
-- Usar una CTE para guardar el promedio de votación (vote_average) por idioma (original_language).
-- Mostrar título, idioma, votación de la película y promedio del idioma, ordenado descendente por vote_average.

-- Primero guardo en la CTE la media de votación agrupada por idioma.
WITH idiomas_promedio AS (
    SELECT original_language,
           AVG(vote_average) AS promedio_votos
    FROM movies
    GROUP BY original_language
)
-- Uno movies con la CTE por idioma para comparar cada película con la media del suyo
-- y quedarme solo con las que la superan.
SELECT m.title,
       m.original_language,
       m.vote_average,
       i.promedio_votos
FROM movies m
INNER JOIN idiomas_promedio i
    ON m.original_language = i.original_language
WHERE m.vote_average > i.promedio_votos
ORDER BY m.vote_average DESC;
