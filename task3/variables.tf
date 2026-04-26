variable "vpc_cidr" {
  description = "CIDR block for the VPC (example: 10.0.0.0/16)"
  type        = string
}

variable "subnet_count" {
  description = "Number of subnets (must be even)"
  type        = number
  validation {
    condition     = var.subnet_count % 2 == 0 && var.subnet_count > 0
    error_message = "subnet_count must be a positive & even number."
  }
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "associate_public_ip" {
  description = "Whether to assign a public IP to the EC2 instance (true/ false)"
  type        = bool
}
