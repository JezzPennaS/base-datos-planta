-- 1. Piezas producidas por línea y por turno
SELECT linea, SUM(piezas_producidas) AS producidas, turno_id
FROM ordenes
GROUP BY linea, turno_id
ORDER BY linea, turno_id;