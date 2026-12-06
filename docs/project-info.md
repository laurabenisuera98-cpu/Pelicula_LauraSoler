# Preseleccion de candidatos con IA

Herramienta de apoyo a RRHH que reduce el trabajo de las empresas antes de las entrevistas.

## Problema
Una empresa recibe muchos CVs por oferta y entrevistar a todos cuesta tiempo y dinero.

## Usuario
Persona de RRHH. Siempre decide ella; la herramienta solo ayuda (no decide sola).

## Funciones
- Puntuar cada candidato segun los requisitos de la oferta (0 a 100).
- Ranking ordenado, con lo que le falta a cada candidato.
- Una pregunta sugerida para la entrevista.
- Preseleccionar a quien llega al minimo (por defecto 50).

## Datos
Solo datos ficticios (candidatos inventados). Nunca CVs reales.

## Tecnologia
- Python (main.py), pandas y matplotlib (analisis.py)
- FastAPI (api.py)
- PostgreSQL (base_datos.sql)
- Docker (Dockerfile) y GitHub Actions (tests automaticos)

## Como se arranca
- Ranking en consola: `python3 main.py`
- API: `python3 -m uvicorn api:app --reload` y abrir http://127.0.0.1:8000/docs
- Analisis y grafico: `python3 analisis.py`

## Como se prueba
`python3 -m pytest` (deben pasar 3 tests). Ana Lopez debe salir primera con 100.

## Cumplimiento
Seleccion de personal con IA = alto riesgo (AI Act) y datos personales (RGPD):
revision humana siempre, explicacion de cada puntuacion y revision de sesgos.
