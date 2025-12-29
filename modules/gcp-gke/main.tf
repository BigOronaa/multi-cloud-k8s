provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

resource "google_container_cluster" "this" {
  name     = var.gke_cluster_name
  location = var.gcp_region

  initial_node_count = var.gke_node_count
  remove_default_node_pool = false

 node_config {
  machine_type = var.gke_machine_type
  disk_size_gb = var.gke_disk_size_gb  # use the new variable
  oauth_scopes = [
    "https://www.googleapis.com/auth/cloud-platform",
  ]
}

  enable_shielded_nodes = true
}

 