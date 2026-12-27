# Public EC2 - Bastion Host
resource "aws_instance" "public_instance" {
  ami                         = local.ami_id
  instance_type               = local.instance_type
  key_name                    = var.key_pair_name
  associate_public_ip_address = true

  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.public_sg.id]

  root_block_device {
    delete_on_termination = local.common_root_block_device.delete_on_termination
    volume_type           = local.common_root_block_device.volume_type
    volume_size           = local.common_root_block_device.volume_size
  }

  tags = merge(local.common_tags, {
    Name = "bastion-host"
  })
}

# Private EC2
resource "aws_instance" "private_instance" {
  ami           = local.ami_id
  instance_type = local.instance_type
  key_name      = var.key_pair_name

  subnet_id              = aws_subnet.private_subnet.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]

  root_block_device {
    delete_on_termination = local.common_root_block_device.delete_on_termination
    volume_type           = local.common_root_block_device.volume_type
    volume_size           = local.common_root_block_device.volume_size
  }

  tags = merge(local.common_tags, {
    Name = "private-instance"
  })
}
