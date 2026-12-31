resource "random_id" "suffix" {
  byte_length = 4
}

resource "google_pubsub_topic" "topic_one" {
  name    = "topic-one-${random_id.suffix.hex}"
  project = "gen-lang-client-0518948364"
}

resource "google_pubsub_subscription" "sub_one" {
  name    = "sub-one-${random_id.suffix.hex}"
  topic   = google_pubsub_topic.topic_one.name
  project = "gen-lang-client-0518948364"

  ack_deadline_seconds = 20
}

resource "google_pubsub_topic" "topic_two" {
  name    = "topic-two-${random_id.suffix.hex}"
  project = "gen-lang-client-0518948364"
}

resource "google_pubsub_subscription" "sub_two" {
  name    = "sub-two-${random_id.suffix.hex}"
  topic   = google_pubsub_topic.topic_two.name
  project = "gen-lang-client-0518948364"

  ack_deadline_seconds = 20
}