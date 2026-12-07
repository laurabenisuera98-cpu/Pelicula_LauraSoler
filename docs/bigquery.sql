-- Analisis de las puntuaciones en BigQuery
-- Antes: cargar ranking.csv (lo genera analisis.py) como tabla "ranking"
--   1. Crear el dataset "preseleccion" en la region europe-southwest1 (Madrid)
--   2. Crear tabla desde un archivo subido: ranking.csv, formato CSV, esquema automatico
-- Cambia TU_PROYECTO por el ID de tu proyecto de GCP.

-- 1. Ranking ordenado (solo las columnas necesarias, no SELECT *)
SELECT nombre, puntuacion
FROM `TU_PROYECTO.preseleccion.ranking`
ORDER BY puntuacion DESC;

-- 2. Preseleccionados (50 puntos o mas) y puntuacion media
SELECT
  COUNTIF(puntuacion >= 50) AS preseleccionados,
  COUNT(*) AS total,
  ROUND(AVG(puntuacion)) AS media
FROM `TU_PROYECTO.preseleccion.ranking`;

-- 3. Que skills faltan mas entre los candidatos (util para la empresa)
SELECT TRIM(skill) AS skill, COUNT(*) AS candidatos_sin_skill
FROM `TU_PROYECTO.preseleccion.ranking`,
  UNNEST(SPLIT(faltan, ',')) AS skill
WHERE faltan IS NOT NULL AND faltan != ''
GROUP BY skill
ORDER BY candidatos_sin_skill DESC;
