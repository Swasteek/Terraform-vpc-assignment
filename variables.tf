variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name used for resource tags."
  type        = string
  default     = "terraform-vpc-assignment"
}

variable "vpc_cidr" {
  description = "CIDR block for the custom VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet."
  type        = string
  default     = "10.0.2.0/24"
}

variable "frontend_instance_type" {
  description = "Instance type for the frontend EC2 instance."
  type        = string
  default     = "t3.micro"
}

variable "backend_instance_type" {
  description = "Instance type for the backend EC2 instance."
  type        = string
  default     = "t3.micro"
}

variable "ssh_allowed_cidr" {
  description = "CIDR allowed to reach the frontend over SSH."
  type        = string
  default     = "0.0.0.0/0"
}

variable "mongodb_port" {
  description = "Port exposed by MongoDB on the backend instance."
  type        = number
  default     = 27017
}

variable "common_tags" {
  description = "Additional tags applied to all supported resources."
  type        = map(string)
  default = {
    ManagedBy   = "Terraform"
    Environment = "assignment"
  }
}
