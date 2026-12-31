output "bucket_name" {
  description = "The name of the GCS bucket."
  value       = google_storage_bucket.data_bucket.name
}

output "service_account_email" {
  description = "The email of the dedicated service account."
  value       = google_service_account.storage_reader.email
}

output "pubsub_topic_name" {
  description = "The name of the Pub/Sub topic."
  value       = google_pubsub_topic.events_topic.name
}

output "pubsub_subscription_name" {
  description = "The name of the Pub/Sub subscription."
  value       = google_pubsub_subscription.events_sub.name
}