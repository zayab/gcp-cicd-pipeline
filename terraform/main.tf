terraform {
  backend "gcs" {
    bucket = "keen-ally-498117-c7-tfstate"
    prefix = "terraform/state"
  }
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "keen-ally-498117-c7"
  region  = "us-central1"
}

resource "google_project_service" "run" {
  service = "run.googleapis.com"
}

resource "google_project_service" "cloudbuild" {
  service = "cloudbuild.googleapis.com"
}

resource "google_project_service" "artifactregistry" {
  service = "artifactregistry.googleapis.com"
}

resource "google_project_service" "secretmanager" {
  service = "secretmanager.googleapis.com"
}

resource "google_artifact_registry_repository" "app_repo" {
  location      = "us-central1"
  repository_id = "app-repo"
  format        = "DOCKER"
  depends_on    = [google_project_service.artifactregistry]
}

resource "google_secret_manager_secret" "db_password" {
  secret_id  = "db-password"
  depends_on = [google_project_service.secretmanager]
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "db_password_value" {
  secret      = google_secret_manager_secret.db_password.id
  secret_data = "MySecurePassword123"
}

output "secret_id" {
  value = google_secret_manager_secret.db_password.secret_id
}
