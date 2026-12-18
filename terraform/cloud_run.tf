# Servicio de Cloud Run con la API de preseleccion (privado, escala a cero).
resource "google_cloud_run_v2_service" "api" {
  name                = "preseleccion-api"
  location            = var.region
  deletion_protection = false

  labels = {
    app = "preseleccion-cvs"
    env = "dev"
  }

  template {
    service_account = google_service_account.api.email

    scaling {
      min_instance_count = 0
      max_instance_count = 1
    }

    containers {
      image = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.preseleccion.repository_id}/api:v1"

      resources {
        limits = {
          cpu    = "1"
          memory = "512Mi"
        }
      }
    }
  }

  depends_on = [google_project_service.apis]
}

output "url_api" {
  value = google_cloud_run_v2_service.api.uri
}
