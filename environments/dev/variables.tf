# AWS variables
variable "aws_region" {
  default = "us-east-1"
}
variable "subnet_ids" {
  type        = list(string)
  description = "List of subnet IDs for the EKS cluster"
  default     = [
    "subnet-00d269bfe2a5c17f7",
    "subnet-0ebd983bc68309e5b"
  ]
}

# GCP variables
variable "gcp_project_id" {}
variable "gcp_region" {}

# Azure variables
variable "azure_resource_group_name" {
  description = "Azure Resource Group name for AKS"
  type        = string
  default     = "dev-aks-rg"
}

variable "azure_location" {
  description = "Azure region for AKS cluster"
  type        = string
  default     = "eastus"
}
