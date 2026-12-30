output "topic_name" {
  description = "The name of the Pub/Sub topic"
  value       = google_pubsub_topic.main.name
}

output "subscription_name" {
  description = "The name of the Pub/Sub pull subscription"
  value       = google_pubsub_subscription.pull.name
}

output "service_account_email" {
  description = "The email of the dedicated service account"
  value       = google_service_account.pubsub_sa.email
}