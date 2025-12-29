variable "cluster_name" {
  type = string
}

variable "region" {
  type = string
}

variable "node_instance_type" {
  type    = string
  default = "t3.medium"
}
variable "subnet_ids" {
  description = "List of subnet IDs for the EKS cluster"
  type        = list(string)
}

