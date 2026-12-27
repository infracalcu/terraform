variable "admin_cidr" {
  description = "Your public IP address allowed to SSH into the Bastion Host"
  type        = string
}

variable "key_pair_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
}
