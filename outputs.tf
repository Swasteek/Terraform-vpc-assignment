output "vpc_id" {
  description = "ID of the custom VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet."
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "ID of the private subnet."
  value       = aws_subnet.private.id
}

output "frontend_public_ip" {
  description = "Public IP address of the frontend EC2 instance."
  value       = aws_instance.frontend.public_ip
}

output "frontend_public_dns" {
  description = "Public DNS name of the frontend EC2 instance."
  value       = aws_instance.frontend.public_dns
}

output "backend_private_ip" {
  description = "Private IP address of the backend EC2 instance."
  value       = aws_instance.backend.private_ip
}

output "mongodb_connection_string" {
  description = "MongoDB connection string reachable from the frontend inside the VPC."
  value       = "mongodb://${aws_instance.backend.private_ip}:${var.mongodb_port}"
}
