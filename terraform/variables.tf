variable "aws_region" {
  description = "AWS region to deploy the EC2 instance"
  type        = string
  default     = "us-east-1"
}

variable "instance_name" {
  description = "Name tag and resource prefix for the EC2 instance and .pem file"
  type        = string
  default     = "simple-ec2"
}

variable "instance_type" {
  description = "EC2 instance type (t3.small recommended for Docker + K3s)"
  type        = string
  default     = "t3.small"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH (restrict to your IP/32 in production)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "root_volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}

variable "root_volume_type" {
  description = "Root EBS volume type"
  type        = string
  default     = "gp3"
}
