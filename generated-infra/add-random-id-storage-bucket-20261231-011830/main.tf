resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "google_storage_bucket" "data_bucket" {
  name                        = "gen-lang-client-0518948364-bucket-${random_id.bucket_suffix.hex}"
  location                    = "us-central1"
  force_destroy               = true
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }
}