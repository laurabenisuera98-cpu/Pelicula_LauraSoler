-- Resumen para RRHH: cuantos candidatos y cuantos pasan el corte.
select
    count(*)                          as total_candidatos,
    countif(preseleccionado)          as preseleccionados,
    round(avg(puntuacion), 1)         as media_puntuacion
from {{ ref('ranking_final') }}
