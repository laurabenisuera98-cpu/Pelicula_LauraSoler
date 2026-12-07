output "repositorio_docker" {
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.preseleccion.repository_id}"
  description = "Ruta donde se suben las imagenes Docker"
}

output "service_account_email" {
  value       = google_service_account.api.email
  description = "Correo de la cuenta de servicio de la API"
}
