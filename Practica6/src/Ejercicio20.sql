-- PRÁCTICA 6 | EJERCICIO 20
-- Base de datos: moviebig.db
-- Enunciado: Esta consulta debería mostrar el idioma original y la nota media de las películas con
-- duración conocida y mayor que 0, solo para idiomas con nota media superior a 6 y al menos 20
-- películas, de mayor a menor nota. Contiene varios errores: encuéntralos, explica cada uno y corrígela.
--
-- Consulta original:
-- SELECT original_language, title, AVG(vote_average) AS media
-- FROM movies
-- WHERE media > 6 AND runtime = NULL
-- GROUP BY original_language
-- ORDER BY media DESC;
--
-- Errores que he encontrado:
-- 1. Sobraba 'title' en el SELECT porque al agrupar por idioma no está en GROUP BY ni en una función de agregación.
-- 2. 'media > 6' no puede ir en WHERE (no se filtran agregaciones ni alias allí); lo paso a HAVING AVG(vote_average) > 6.
-- 3. 'runtime = NULL' no funciona en SQL; además pide duración conocida y mayor que 0, así que es runtime IS NOT NULL AND runtime > 0.
-- 4. Faltaba exigir al menos 20 películas por idioma, así que añado COUNT(*) >= 20 en el HAVING.
--
-- Resultado esperado: 5 filas. Primera fila: es | 6.659375.

SELECT original_language,
       AVG(vote_average) AS media
FROM movies
WHERE runtime IS NOT NULL
  AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6
   AND COUNT(*) >= 20
ORDER BY media DESC;
