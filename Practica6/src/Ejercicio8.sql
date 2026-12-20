-- PRÁCTICA 6 | EJERCICIO 8
-- Base de datos: crash.db
-- Enunciado: Por año del accidente, calcula el número de accidentes y el total de fallecidos.
-- Muestra solo los años con al menos 80 accidentes, de más a menos accidentes.
-- Columnas: anio, accidentes, muertos. Atención: datecrash es texto con formato MM/DD/AAAA.
-- Resultado esperado: 17 filas. Primera fila: 1972 | 104 | 2937.

-- Como datecrash es texto MM/DD/AAAA, el año empieza en la posición 7 y ocupa 4 caracteres.
-- Filtro los años con HAVING porque el conteo se hace después de agrupar.
SELECT SUBSTR(datecrash, 7, 4) AS anio,
       COUNT(*) AS accidentes,
       SUM(fatalities) AS muertos
FROM crash
GROUP BY anio
HAVING COUNT(*) >= 80
ORDER BY accidentes DESC;
