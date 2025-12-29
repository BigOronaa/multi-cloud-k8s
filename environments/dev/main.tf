# AWS EKS module
module "aws_eks" {
  source = "../../modules/aws-eks"

  cluster_name = "dev-eks-cluster"
  region       = var.aws_region

  subnet_ids = [
    "subnet-00d269bfe2a5c17f7",
    "subnet-0ebd983bc68309e5b"
  ]
}

# GCP GKE module
module "gcp_gke" {
  source           = "../../modules/gcp-gke"
  gcp_project_id   = var.gcp_project_id
  gcp_region       = var.gcp_region
  gke_cluster_name = "dev-gke-cluster"
  gke_node_count   = 1
  gke_machine_type = "e2-medium"
  gke_disk_size_gb = 50
}

# Azure AKS module (optional, will work when you have Azure account)
module "azure_aks" {
  source               = "../../modules/azure-aks"
  resource_group_name  = var.azure_resource_group_name
  location             = var.azure_location
  aks_cluster_name     = "dev-aks-cluster"
  node_count           = 1
  node_vm_size         = "Standard_DS2_v2"
  kubernetes_version   = "1.34.0"
}
module "interconnect" {
  source = "../../modules/interconnect"

  enabled     = false   # VERY IMPORTANT
  aws_vpc_id  = module.aws_eks.vpc_id
  gcp_network = "default"
  region      = var.aws_region
}
