resource "aws_eks_cluster" "mern_eks_cluster" {
  name     = "mern-eks-cluster"
  role_arn = var.eks_cluster_arn
  
  vpc_config {
    endpoint_public_access = true
    subnet_ids = [
      var.public_subnet_id,
      var.private_subnet_id,
      var.database_subnet_id,
    ]
  }


  depends_on = [
    var.eks_cluster_policy,
    var.eks_vpc_resource_controller  
    ]
  
}

data "aws_eks_cluster_auth" "cluster" {
  name = aws_eks_cluster.mern_eks_cluster.name
}

provider "kubernetes" {
  host                   = aws_eks_cluster.mern_eks_cluster.endpoint
  cluster_ca_certificate = base64decode(aws_eks_cluster.mern_eks_cluster.certificate_authority[0].data)
  # token                  = data.aws_eks_cluster_auth.cluster.token
  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    args        = ["eks", "get-token", "--cluster-name", aws_eks_cluster.mern_eks_cluster.name]
    command     = "aws"
  }
}