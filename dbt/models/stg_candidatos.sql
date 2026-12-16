-- Capa staging: limpia los datos de origen (nombres y tipos).
select
    trim(nombre)                  as nombre,
    cast(puntuacion as int64)     as puntuacion,
    faltan
from {{ source('preseleccion', 'ranking') }}
