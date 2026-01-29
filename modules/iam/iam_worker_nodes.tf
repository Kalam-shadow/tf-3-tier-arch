# 1. Create the IAM Role for Worker Nodes
resource "aws_iam_role" "node_group_role" {
  name = "mern-eks-node-group-role"

  # The trust relationship allows EC2 instances to assume this role
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
}

# 2. Attach Mandatory Policy: Worker Node Policy
# This allows nodes to connect to the EKS cluster control plane.
resource "aws_iam_role_policy_attachment" "node_AmazonEKSWorkerNodePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.node_group_role.name
}

# 3. Attach Mandatory Policy: EKS CNI Policy
# This is required for pod networking within your VPC.
resource "aws_iam_role_policy_attachment" "node_AmazonEKS_CNI_Policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.node_group_role.name
}

# 4. Attach Mandatory Policy: ECR Read Only
# Since you pushed your images to ECR, the nodes MUST have this to pull them.
resource "aws_iam_role_policy_attachment" "node_AmazonEC2ContainerRegistryReadOnly" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.node_group_role.name
}