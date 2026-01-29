# 1. Create the IAM Role for the EKS Cluster
resource "aws_iam_role" "eks_cluster_role" {
  name = "mern-eks-cluster-role"

  # The "Assume Role Policy" (Trust Relationship) 
  # This tells AWS that the EKS service is allowed to use this role.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "eks.amazonaws.com"
        }
      },
    ]
  })
}

# 2. Attach the mandatory EKS Cluster Policy
# This policy provides the permissions to create the cluster control plane.
resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.eks_cluster_role.name
}

# 3. Optional but recommended: Attach the VPC Resource Controller Policy
# This allows EKS to manage security group rules for pods.
resource "aws_iam_role_policy_attachment" "eks_vpc_resource_controller" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSVPCResourceController"
  role       = aws_iam_role.eks_cluster_role.name
}