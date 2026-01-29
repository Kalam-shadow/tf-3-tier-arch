variable "public_subnet_id" {
    description = "ID of public subnet"
    type = string
}
variable "private_subnet_id" {
    description = "ID of private subnet"
    type = string
}
variable "database_subnet_id" {
    description = "ID of database subnet"
    type = string
}


variable "eks_cluster_arn" {
  description = "ARN of the EKS Cluster"
  type = string
}
variable "eks_cluster_policy" {
  description = "ARN of the EKS Cluster Policy"
  type = string
}
variable "eks_vpc_resource_controller" {
  description = "ARN of the EKS VPC Resource Controller"
  type = string
}


variable "node_group_role" {
  description = "ARN of the Node Group Role"
  type = string
}
variable "AmazonEKSWorkerNodePolicy" {
  description = "ARN of the Amazon EKS Worker Node Policy"
  type = string
}
variable "AmazonEKS_CNI_Policy" {
  description = "ARN of the Amazon EKS CNI Policy"
  type = string
}
variable "AmazonEC2ContainerRegistryReadOnly" {
  description = "ARN of the Amzon EC2 Container Registry"
  type = string
}


variable "instance_types" {
  description = "Instance types for the EKS node group"
  type = list(string)
}

variable "ami_type" {
  description = "AMI type for the EKS node group"
  type = string
}


variable "db_username" {
  description = "Database username"
  type = string
}

variable "db_password" {
  description = "Database password"
  type = string
}

variable "frontend_image" {
  description = "Frontend image name"
  type = string
}
variable "backend_image" {
  description = "Backend image name"
  type = string
}
variable "database_image" {
  description = "Database image name"
  type = string
}