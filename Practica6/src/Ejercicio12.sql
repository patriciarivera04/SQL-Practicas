-- PRÁCTICA 6 | EJERCICIO 12
-- Base de datos: crash.db
-- Enunciado: En una sola consulta, obtén el total de accidentes, cuántos tienen número de vuelo
-- (flight_number) informado y cuántos no. Columnas: accidentes, con_vuelo, sin_vuelo.
-- Resultado esperado: 1 fila. Primera fila: 5268 | 1069 | 4199.

-- COUNT(*) cuenta todas las filas y COUNT(columna) ignora los NULL; restándolos saco los que faltan.
SELECT COUNT(*) AS accidentes,
       COUNT(flight_number) AS con_vuelo,
       COUNT(*) - COUNT(flight_number) AS sin_vuelo
FROM crash;
