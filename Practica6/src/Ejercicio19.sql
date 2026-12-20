-- PRÁCTICA 6 | EJERCICIO 19
-- Base de datos: moviebig.db
-- Enunciado: Muestra los idiomas con al menos 20 películas cuya nota media (vote_average) supera la
-- nota media de todas las películas. Columnas: original_language, peliculas y nota (media con 2
-- decimales). Ordénalos de mayor a menor nota.
-- Resultado esperado: 4 filas. Primera fila: es | 32 | 6.66.

-- Aquí la subconsulta va en HAVING porque comparo la media de cada grupo (idioma) con la media total.
SELECT original_language,
       COUNT(*) AS peliculas,
       ROUND(AVG(vote_average), 2) AS nota
FROM movies
GROUP BY original_language
HAVING COUNT(*) >= 20
   AND AVG(vote_average) > (SELECT AVG(vote_average) FROM movies)
ORDER BY nota DESC;
