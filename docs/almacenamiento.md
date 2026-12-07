# Almacenamiento de datos en GCP

Decision de donde guardar cada dato del proyecto de preseleccion de candidatos,
aplicando las cuatro preguntas de la clase: cuantos datos, cuanto se puede esperar,
como estan organizados y que se va a hacer con ellos.

## 1. Dos tipos de carga: OLTP y OLAP
| | OLTP (operar) | OLAP (analizar) |
|---|---|---|
| Objetivo | Registrar el dia a dia | Tomar decisiones con el historico |
| Acceso | Muchas operaciones cortas | Consultas complejas sobre muchos datos |
| En este proyecto | Guardar candidatos, ofertas y puntuaciones | Ver tendencias, sesgos y metricas de RRHH |
| Servicio de GCP | Cloud SQL (PostgreSQL) | BigQuery |

## 2. Decision por tipo de dato

| Dato | Donde | Por que |
|---|---|---|
| Candidatos, ofertas y puntuaciones (el esquema de base_datos.sql) | Cloud SQL con PostgreSQL | Datos relacionales con claves foraneas y transacciones: una puntuacion nunca debe quedar sin candidato |
| Historico de puntuaciones para analisis | BigQuery | Consultas agregadas (medias, % de preseleccionados, skills que mas faltan); almacenamiento por columnas |
| Archivos originales de los CVs (PDF, Word) | Cloud Storage (data lake) | Son archivos, no filas. Se pueden consultar desde BigQuery con tablas externas / BigLake |

## 3. Por que no una sola base de datos
- Cloud SQL es "la maquina que alquilamos a Google": ideal para operar, pero lee filas enteras.
- BigQuery es serverless: Google administra todo y solo lee las columnas que pides.
- Son complementarios: uno opera, el otro ayuda a decidir.

## 4. Flujo de datos previsto
Cloud SQL (puntuaciones del dia a dia) -> carga -> BigQuery (analisis) -> panel para RRHH.

## 5. Costes (importante)
- Cloud SQL se cobra mientras la instancia esta encendida, aunque no se use: en este proyecto
  no se crea una instancia real; se documenta el diseno y se prueba en local (PostgreSQL / pgAdmin).
- BigQuery cobra por datos almacenados y por bytes escaneados en cada consulta, con una cuota
  gratuita mensual (comprobar el limite actual en la pagina de precios de Google).
  Buena practica: seleccionar solo las columnas necesarias, nunca SELECT *.

## 6. Cumplimiento
- Region europe-southwest1 (Madrid) para que los datos personales se queden en la UE (RGPD).
- Con datos reales: acceso por roles de minimo privilegio y CVs originales cifrados y con retencion limitada.
- Los ficheros de CVs reales nunca se suben a GitHub (data/cvs/ esta en .gitignore).

## 7. NoSQL
Los PDFs de esta parte no cubren bases NoSQL. Si se necesitara guardar el texto extraido
de cada CV con estructura variable, una opcion seria Firestore; queda como mejora futura.
