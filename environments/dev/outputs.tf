output "aws_eks_cluster_name" {
  value = module.aws_eks.cluster_name
}

output "aws_eks_endpoint" {
  value = module.aws_eks.cluster_endpoint
}
