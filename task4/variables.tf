variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "subnet_count" {
  description = "Number of subnets (split evenly public/private)"
  type        = number
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "associate_public_ip" {
  description = "Whether to assign a public IP to the EC2 instance"
  type        = bool
}

variable "min_instances" {
  description = "Minimum number of EC2 instances in the Auto Scaling Group"
  type        = number
}

variable "max_instances" {
  description = "Maximum number of EC2 instances in the Auto Scaling Group"
  type        = number
}