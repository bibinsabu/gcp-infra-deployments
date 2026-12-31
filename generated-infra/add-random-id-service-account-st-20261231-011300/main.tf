resource "random_id" "suffix" {
  byte_length = 4
}

locals {
  apps = ["app-one", "app-two", "app-three"]
}

resource "google_service_account" "service_accounts" {
  for_each     = toset(local.apps)
  account_id   = "sa-${each.key}-${random_id.suffix.hex}"
  display_name = "Service Account for ${each.key}"
  project      = "gen-lang-client-0518948364"
}

resource "google_storage_bucket" "buckets" {
  for_each                    = toset(local.apps)
  name                        = "gen-lang-client-0518948364-${each.key}-${random_id.suffix.hex}"
  location                    = "US-CENTRAL1"
  uniform_bucket_level_access = true
  force_destroy               = true
  project                     = "gen-lang-client-0518948364"
}

resource "google_storage_bucket_iam_member" "bindings" {
  for_each = toset(local.apps)
  bucket   = google_storage_bucket.buckets[each.key].name
  role     = "roles/storage.objectAdmin"
  member   = "serviceAccount:${google_service_account.service_accounts[each.key].email}"
}