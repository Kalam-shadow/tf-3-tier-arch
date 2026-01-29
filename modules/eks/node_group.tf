resource "aws_eks_node_group" "mern_node_group" {
  cluster_name    = aws_eks_cluster.mern_eks_cluster.name
  node_group_name = "mern-node-group"
  node_role_arn   = var.node_group_role
  subnet_ids      = [var.private_subnet_id, var.database_subnet_id]

  scaling_config {
    desired_size = 2
    max_size     = 3
    min_size     = 1
  }

  instance_types = var.instance_types
  ami_type = var.ami_type
  depends_on = [
    var.AmazonEKSWorkerNodePolicy,
    var.AmazonEKS_CNI_Policy,
    var.AmazonEC2ContainerRegistryReadOnly
  ]
}