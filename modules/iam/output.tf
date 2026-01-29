output "eks_cluster_arn" {
  description = "The ARN of the EKS Cluster"
  value       = aws_iam_role.eks_cluster_role.arn
}
output "eks_cluster_policy" {
  description = "The ARN of the EKS Cluster Policy"
  value       = aws_iam_role_policy_attachment.eks_cluster_policy.policy_arn
}
output "eks_vpc_resource_controller" {
  description = "the ARN of the EKS VPC controller"
  value = aws_iam_role_policy_attachment.eks_vpc_resource_controller.policy_arn
}

output "node_group_role" {
  description = "the ARN of the node group role"
  value = aws_iam_role.node_group_role.arn
}
output "AmazonEKSWorkerNodePolicy" {
  description = "The ARN of the Amazon EKS Worker Node Policy"
  value = aws_iam_role_policy_attachment.node_AmazonEKSWorkerNodePolicy.policy_arn
}
output "AmazonEKS_CNI_Policy" {
  description = "The ARN of the Amazon EKS CNI Policy"
  value = aws_iam_role_policy_attachment.node_AmazonEKS_CNI_Policy.policy_arn
}
output "AmazonEC2ContainerRegistryReadOnly" {
  description = "The ARN of the Amazon EC2 Container Registry policy"
  value = aws_iam_role_policy_attachment.node_AmazonEC2ContainerRegistryReadOnly.policy_arn
}