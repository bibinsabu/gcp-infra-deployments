output "topic_one_name" {
  value       = google_pubsub_topic.topic_one.name
  description = "The name of the first Pub/Sub topic."
}

output "subscription_one_name" {
  value       = google_pubsub_subscription.sub_one.name
  description = "The name of the first Pub/Sub subscription."
}

output "topic_two_name" {
  value       = google_pubsub_topic.topic_two.name
  description = "The name of the second Pub/Sub topic."
}

output "subscription_two_name" {
  value       = google_pubsub_subscription.sub_two.name
  description = "The name of the second Pub/Sub subscription."
}