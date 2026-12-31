output "service_account_emails" {
  value       = { for k, sa in google_service_account.service_accounts : k => sa.email }
  description = "Emails of the created service accounts"
}

output "bucket_names" {
  value       = { for k, b in google_storage_bucket.buckets : k => b.name }
  description = "Names of the created GCS buckets"
}