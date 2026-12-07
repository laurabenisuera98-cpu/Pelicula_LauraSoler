variable "project_id" {
  type        = string
  description = "ID del proyecto de GCP (el que da EDEM)"
}

variable "region" {
  type        = string
  default     = "europe-southwest1"
  description = "Region de GCP: Madrid, para que los datos se queden en la UE"
}

variable "apis" {
  type        = list(string)
  description = "APIs de GCP que se activan"
  default = [
    "run.googleapis.com",
    "artifactregistry.googleapis.com",
    "iam.googleapis.com",
    "logging.googleapis.com",
  ]
}
