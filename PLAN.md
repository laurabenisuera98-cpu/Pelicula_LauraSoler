# Plan por fases

Cada fase termina con algo que se puede probar.

## Fase 1 · Puntuacion y ranking (HECHA)
- main.py puntua candidatos y genera el ranking.
- Se comprueba con: `python3 -m pytest` (3 tests) y `python3 main.py`.

## Fase 2 · Analisis y grafico (HECHA)
- analisis.py con pandas: ranking, preseleccionados, grafico ranking.png.
- Se comprueba con: `python3 analisis.py`.

## Fase 3 · Base de datos (HECHA)
- base_datos.sql con ofertas, candidatos y puntuaciones relacionadas.
- Se comprueba con: ejecutar el archivo en pgAdmin y ver el ranking.

## Fase 4 · API (HECHA)
- api.py con FastAPI.
- Se comprueba con: abrir /docs y probar GET /ranking.

## Fase 5 · Empaquetado y automatizacion (HECHA)
- Dockerfile y GitHub Actions.
- Se comprueba con: `docker run` y el check verde en la pestana Actions.

## Fase 6 · IA (PENDIENTE, bloque de IA)
- Extraer skills del texto de un CV con un LLM, en vez de listas escritas a mano.
- Se comprueba con: 4 de 5 CVs de prueba bien extraidos.

## Fase 7 · Cloud (PENDIENTE, bloque Cloud)
- Desplegar la API en GCP (Cloud Run) y guardar los datos en la nube.
- Se comprueba con: una URL publica que responde en /ranking.
