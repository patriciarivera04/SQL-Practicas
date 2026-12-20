-- PRÁCTICA 6 | EJERCICIO 4
-- Base de datos: moviebig.db
-- Enunciado: Muestra title, original_language y budget de las películas cuyo idioma original no sea
-- inglés (en), francés (fr) ni español (es) y cuyo presupuesto supere los 50.000.000.
-- Ordénalas de mayor a menor presupuesto.
-- Resultado esperado: 6 filas. Primera fila: The Flowers of War | zh | 94000000.

SELECT title, original_language, budget
FROM movies
WHERE original_language NOT IN ('en', 'fr', 'es')
  AND budget > 50000000
ORDER BY budget DESC;
