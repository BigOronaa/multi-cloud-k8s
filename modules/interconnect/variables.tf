variable "enabled" {
  description = "Enable or disable interconnection resources"
  type        = bool
  default     = false
}

variable "aws_vpc_id" {
  description = "AWS VPC ID hosting EKS"
  type        = string
}

variable "gcp_network" {
  description = "GCP VPC network hosting GKE"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}
