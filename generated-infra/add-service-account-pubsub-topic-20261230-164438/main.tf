resource "google_service_account" "pubsub_sa" {
  account_id   = "pubsub-worker-sa-0518948364"
  display_name = "Dedicated Service Account for Pub/Sub Worker"
  project      = "gen-lang-client-0518948364"
}

resource "google_pubsub_topic" "main" {
  name    = "app-events-topic-0518948364"
  project = "gen-lang-client-0518948364"

  message_storage_policy {
    allowed_persistence_regions = [
      "us-central1",
    ]
  }
}

resource "google_pubsub_subscription" "pull" {
  name    = "app-events-pull-sub-0518948364"
  topic   = google_pubsub_topic.main.name
  project = "gen-lang-client-0518948364"

  ack_deadline_seconds = 20

  expiration_policy {
    ttl = "2678400s" # 31 days
  }

  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }

  enable_message_ordering = false
}