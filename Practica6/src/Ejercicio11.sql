-- PRÁCTICA 6 | EJERCICIO 11
-- Base de datos: moviebig.db
-- Enunciado: Clasifica las películas por duración (ignora las que no tienen runtime):
-- 'Corta' si dura menos de 90 minutos, 'Normal' de 90 a 120 y 'Larga' si dura más de 120.
-- Cuenta cuántas películas hay de cada tipo, de más a menos.
-- Resultado esperado: 3 filas. Primera fila: Normal | 3108.

-- Quito los runtime NULL dentro de la CTE para no clasificar películas sin duración.
WITH clasificacion AS (
    SELECT CASE
               WHEN runtime < 90 THEN 'Corta'
               WHEN runtime <= 120 THEN 'Normal'
               ELSE 'Larga'
           END AS tipo
    FROM movies
    WHERE runtime IS NOT NULL
)
SELECT tipo, COUNT(*) AS cantidad
FROM clasificacion
GROUP BY tipo
ORDER BY cantidad DESC;
