-- PRÁCTICA 6 | EJERCICIO 15
-- Base de datos: world.db
-- Enunciado: Para los países de África (continent = 'Africa'), muestra name, continent, lifeexpectancy
-- y la esperanza de vida media de su continente redondeada a 1 decimal (esperanza_media). Quédate solo
-- con los países cuya esperanza de vida supera esa media (ya redondeada), de mayor a menor.
-- Resultado esperado: 22 filas. Primera fila: Saint Helena | Africa | 76.8 | 52.6.

-- Guardo la media ya redondeada en la CTE para poder usarla luego tanto en el SELECT como en el WHERE.
WITH media_continente AS (
    SELECT continent,
           ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    GROUP BY continent
)
SELECT c.name,
       c.continent,
       c.lifeexpectancy,
       m.esperanza_media
FROM country c
INNER JOIN media_continente m
    ON c.continent = m.continent
WHERE c.continent = 'Africa'
  AND c.lifeexpectancy > m.esperanza_media
ORDER BY c.lifeexpectancy DESC;
