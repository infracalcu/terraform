variable "aws_region" {
  type        = string
  description = "AWS deployment region."
  default     = "us-east-1"
}

variable "ec2_instance_type" {
  type        = string
  description = "EC2 instance type."
  default     = "t3.micro"
}

variable "ec2_volume_size" {
  type        = number
  description = "Root EBS volume size in GB."
  default     = 20

  validation {
    condition     = var.ec2_volume_size >= 10
    error_message = "The root volume size must be at least 10 GB."
  }
}

variable "environment" {
  type        = string
  description = "Deployment environment."
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "additional_tags" {
  type        = map(string)
  description = "Additional AWS resource tags."
  default     = {}
}
