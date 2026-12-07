# 1. Activar solo las APIs necesarias
resource "google_project_service" "apis" {
  for_each = toset(var.apis)

  service            = each.value
  disable_on_destroy = false
}

# 2. Repositorio de imagenes Docker (Artifact Registry)
resource "google_artifact_registry_repository" "preseleccion" {
  repository_id = "preseleccion"
  location      = var.region
  format        = "DOCKER"
  description   = "Imagenes Docker de la API de preseleccion de candidatos"

  labels = {
    app = "preseleccion-cvs"
    env = "dev"
  }

  depends_on = [google_project_service.apis]
}

# 3. Identidad propia de la aplicacion (minimo privilegio: sin roles por ahora)
resource "google_service_account" "api" {
  account_id   = "sa-preseleccion-api"
  display_name = "API de preseleccion de candidatos"

  depends_on = [google_project_service.apis]
}
