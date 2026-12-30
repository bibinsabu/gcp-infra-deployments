output "url" {
  description = "The URL on which the deployed service is available."
  value       = google_cloud_run_v2_service.hello.uri
}