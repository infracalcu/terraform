locals {
  ami_id        = "ami-03bb220679d2049ac"
  instance_type = "t2.micro"

  common_tags = {
    CreatedBy = "Terraform"
    Project   = "VPC-Demo"
  }

  common_root_block_device = {
    delete_on_termination = true
    volume_type           = "gp3"
    volume_size           = 8
  }
}
