# Cloud: preparacion en Google Cloud (GCP)

Documento de diseno del despliegue en la nube del proyecto de preseleccion de candidatos.
Los comandos de abajo se ejecutan en el proyecto de GCP que da EDEM, no en otro.

## 1. Por que la nube para este proyecto
- Una oferta puede recibir 10 CVs o 2.000: la demanda cambia mucho (elasticidad).
- No hay que comprar ni mantener servidores (on-prem): se paga por uso.
- Servicios gestionados (Cloud Run, Cloud SQL) = menos mantenimiento.

## 2. Decisiones de diseno

| Decision | Eleccion | Motivo |
|---|---|---|
| Region | europe-southwest1 (Madrid) | Datos personales: se quedan en la UE (RGPD) y cerca del usuario |
| Modelo de servicio de la API | PaaS: Cloud Run | Se sube el contenedor (Dockerfile ya hecho) y Google gestiona servidores y escalado |
| Registro de imagenes | Artifact Registry (no Container Registry, retirado) | Guardar la imagen Docker de la API |
| Identidad de la app | Service account propia: sa-preseleccion-api | Minimo privilegio: no usar la cuenta por defecto con rol Editor |
| Claves | Nunca descargar claves JSON | Un token corto adjunto a la app; las claves se filtran |
| Entornos | Un proyecto por entorno si se necesita (dev / prd) | Aqui: solo dev, es un proyecto de curso |
| Costes | Presupuesto con alertas (50 %, 90 %, 100 %) | Los presupuestos avisan, no frenan el gasto |

## 3. Convencion de nombres
Todo en minusculas y con guiones.

| Recurso | Patron | Ejemplo |
|---|---|---|
| Service account | sa-<app> | sa-preseleccion-api |
| Repositorio Docker | <app> | preseleccion |
| Etiquetas (labels) | app, env | app=preseleccion-cvs, env=dev |

## 4. Subir la imagen (siguiente paso del proyecto)
El repositorio de imagenes, la cuenta de servicio y las APIs se crean con Terraform
(carpeta terraform): `tf apply`. Despues se sube la imagen:
```
gcloud auth configure-docker europe-southwest1-docker.pkg.dev
docker build --platform linux/amd64 -t europe-southwest1-docker.pkg.dev/TU_PROYECTO/preseleccion/api:v1 .
docker push europe-southwest1-docker.pkg.dev/TU_PROYECTO/preseleccion/api:v1
```
Nota: `--platform linux/amd64` es necesario en Mac con chip Apple; si no, falla con "exec format error".
Se despliega siempre una version concreta (v1), nunca "latest".

## 5. Seguridad y cumplimiento
- Datos ficticios mientras sea un proyecto de curso. Con datos reales: RGPD y AI Act (alto riesgo).
- Minimo privilegio: la service account solo tendra los roles que necesite su tarea.
- La API del proyecto aun no tiene autenticacion: antes de uso real, anadir clave de API o JWT.

## 6. Limpieza (para no gastar credito)
- Borrar maquinas virtuales y discos que no se usen: se cobran aunque esten parados.
- Borrar imagenes antiguas de Artifact Registry al terminar.
