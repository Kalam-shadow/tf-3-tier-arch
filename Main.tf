module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  cidr_block_public = "10.0.1.0/24"
  cidr_block_private = "10.0.2.0/24"
  cidr_block_database = "10.0.3.0/24"
}

module "iam" {
  source = "./modules/iam"

}
module "eks" {
  source = "./modules/eks"

  public_subnet_id   = module.vpc.public_subnet_id
  private_subnet_id  = module.vpc.private_subnet_id
  database_subnet_id = module.vpc.database_subnet_id

  eks_cluster_arn             = module.iam.eks_cluster_arn
  eks_cluster_policy          = module.iam.eks_cluster_policy
  eks_vpc_resource_controller = module.iam.eks_vpc_resource_controller

  node_group_role = module.iam.node_group_role
  AmazonEKSWorkerNodePolicy = module.iam.AmazonEKSWorkerNodePolicy
  AmazonEKS_CNI_Policy = module.iam.AmazonEKS_CNI_Policy
  AmazonEC2ContainerRegistryReadOnly = module.iam.AmazonEC2ContainerRegistryReadOnly

  instance_types  = ["t3.medium"]
  ami_type        = "AL2023_x86_64_STANDARD"
  db_username     = "root"
  db_password     = "mysql123"

  frontend_image  = "444598752116.dkr.ecr.ap-south-1.amazonaws.com/mern/frontend:latest"
  backend_image   = "444598752116.dkr.ecr.ap-south-1.amazonaws.com/mern/backend:latest"
  database_image  = "444598752116.dkr.ecr.ap-south-1.amazonaws.com/mern/database:latest"
}