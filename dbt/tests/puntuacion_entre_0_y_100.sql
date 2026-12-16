-- Si devuelve filas, el test falla: la puntuacion debe estar entre 0 y 100.
select *
from {{ ref('stg_candidatos') }}
where puntuacion < 0 or puntuacion > 100
