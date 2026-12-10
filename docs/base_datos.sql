-- Base de datos del proyecto: preseleccion de candidatos
-- Tablas: ofertas (1) -> (N) puntuaciones (N) <- (1) candidatos

-- 1. TABLAS (DDL)
CREATE TABLE IF NOT EXISTS ofertas (
    id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    puesto    VARCHAR(100) NOT NULL,
    requisitos TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS candidatos (
    id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  VARCHAR(100) NOT NULL,
    skills  TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS puntuaciones (
    id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    oferta_id    INTEGER NOT NULL REFERENCES ofertas(id),
    candidato_id INTEGER NOT NULL REFERENCES candidatos(id),
    puntuacion   INTEGER NOT NULL,
    faltan       TEXT
);

-- 2. DATOS DE EJEMPLO (INSERT)
INSERT INTO ofertas (puesto, requisitos) VALUES
    ('Data Analyst', 'python, sql, power bi, ingles'),
    ('Marketing Digital', 'excel, redes sociales, ingles');

INSERT INTO candidatos (nombre, skills) VALUES
    ('Ana Lopez',  'python, sql, power bi, ingles'),
    ('Luis Perez', 'excel, sql, ingles'),
    ('Marta Gil',  'python, frances');

INSERT INTO puntuaciones (oferta_id, candidato_id, puntuacion, faltan) VALUES
    (1, 1, 100, NULL),
    (1, 2, 50, 'python, power bi'),
    (1, 3, 25, 'sql, power bi, ingles'),
    (2, 2, 67, 'redes sociales');

-- 3. CONSULTAS (SELECT)

-- Ranking de candidatos para la oferta 1 (JOIN + ORDER BY)
SELECT c.nombre, p.puntuacion, COALESCE(p.faltan, 'Nada') AS faltan
FROM puntuaciones p
INNER JOIN candidatos c ON c.id = p.candidato_id
WHERE p.oferta_id = 1
ORDER BY p.puntuacion DESC;

-- Candidatos preseleccionados: 50 puntos o mas (WHERE)
SELECT c.nombre, p.puntuacion
FROM puntuaciones p
INNER JOIN candidatos c ON c.id = p.candidato_id
WHERE p.oferta_id = 1 AND p.puntuacion >= 50
ORDER BY p.puntuacion DESC;

-- Media de puntuacion por oferta (GROUP BY)
SELECT o.puesto, COUNT(*) AS candidatos, ROUND(AVG(p.puntuacion)) AS media
FROM puntuaciones p
INNER JOIN ofertas o ON o.id = p.oferta_id
GROUP BY o.puesto;

-- Candidatos que aun no se han puntuado para ninguna oferta (LEFT JOIN + IS NULL)
SELECT c.nombre
FROM candidatos c
LEFT JOIN puntuaciones p ON p.candidato_id = c.id
WHERE p.id IS NULL;
