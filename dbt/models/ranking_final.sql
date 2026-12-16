-- Ranking final: posicion y si pasa el corte del 50%.
select
    nombre,
    puntuacion,
    faltan,
    rank() over (order by puntuacion desc) as posicion,
    puntuacion >= 50                       as preseleccionado
from {{ ref('stg_candidatos') }}
