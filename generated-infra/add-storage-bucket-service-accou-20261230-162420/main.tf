resource "google_storage_bucket" "private_bucket" {
  name                        = "gen-lang-client-0518948364-data-bucket"
  location                    = "us-central1"
  uniform_bucket_level_access = true
  force_destroy               = true

  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }
}

resource "google_service_account" "storage_reader" {
  account_id   = "storage-reader-sa"
  display_name = "Storage Object Viewer Service Account"
  project      = "gen-lang-client-0518948364"
}

resource "google_storage_bucket_iam_member" "bucket_viewer" {
  bucket = google_storage_bucket.private_bucket.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${google_service_account.storage_reader.email}"
}

resource "google_pubsub_topic" "events_topic" {
  name    = "gen-lang-client-0518948364-events"
  project = "gen-lang-client-0518948364"
}

resource "google_pubsub_subscription" "events_pull_sub" {
  name    = "gen-lang-client-0518948364-events-sub"
  topic   = google_pubsub_topic.events_topic.name
  project = "gen-lang-client-0518948364"

  ack_deadline_seconds       = 20
  message_retention_duration = "604800s"
}
