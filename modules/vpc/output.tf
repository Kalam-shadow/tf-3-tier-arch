output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.vpc_mern.id
}

output "public_subnet_id" {
  description = "The ID of the public subnet"
  value       = aws_subnet.public_mern.id
}
output "private_subnet_id" {
  description = "The ID of private subnet"
  value       = aws_subnet.private_mern.id
}
output "database_subnet_id" {
  description = "The ID of the database subnet"
  value       = aws_subnet.database_mern.id
}