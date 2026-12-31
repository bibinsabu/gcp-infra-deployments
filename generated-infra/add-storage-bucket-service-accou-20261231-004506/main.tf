resource "google_storage_bucket" "data_bucket" {
  name                        = "gen-lang-client-0518948364-secure-bucket"
  location                    = "US-CENTRAL1"
  force_destroy               = true
  uniform_bucket_level_access = true

  public_access_prevention = "enforced"

  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      age = 30
    }
  }
}

resource "google_service_account" "storage_reader" {
  account_id   = "storage-reader-sa"
  display_name = "Storage Object Viewer Service Account"
}

resource "google_storage_bucket_iam_member" "bucket_viewer" {
  bucket = google_storage_bucket.data_bucket.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${google_service_account.storage_reader.email}"
}

resource "google_pubsub_topic" "events_topic" {
  name = "gen-lang-client-0518948364-events-topic"
}

resource "google_pubsub_subscription" "events_sub" {
  name  = "gen-lang-client-0518948364-events-sub"
  topic = google_pubsub_topic.events_topic.name

  ack_deadline_seconds = 20
}