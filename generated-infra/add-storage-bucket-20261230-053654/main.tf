resource "google_storage_bucket" "free_tier_bucket" {
  name                        = "gen-lang-client-0518948364-secure-bucket"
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