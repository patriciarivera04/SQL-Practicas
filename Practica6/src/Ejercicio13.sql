-- PRÁCTICA 6 | EJERCICIO 13
-- Base de datos: world.db
-- Enunciado: Considera solo los idiomas oficiales (isofficial = 'T') de la tabla countrylanguage.
-- Para cada idioma, cuenta en cuántos países es oficial y muestra solo los que lo son en al menos
-- 5 países. Ordena por número de países (de mayor a menor) y, a igualdad, por idioma.
-- Resultado esperado: 6 filas. Primera fila: English | 44.

-- Primero filtro con WHERE (idiomas oficiales), luego agrupo y al final filtro los grupos con HAVING.
SELECT language, COUNT(*) AS paises
FROM countrylanguage
WHERE isofficial = 'T'
GROUP BY language
HAVING COUNT(*) >= 5
ORDER BY paises DESC, language ASC;
