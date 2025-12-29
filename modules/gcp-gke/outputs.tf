output "gke_cluster_name" {
  value       = google_container_cluster.this.name
  description = "The name of the GKE cluster"
}

output "gke_endpoint" {
  value       = google_container_cluster.this.endpoint
  description = "The endpoint of the GKE cluster"
}

output "gke_location" {
  value       = google_container_cluster.this.location
  description = "The region where the cluster is deployed"
}
