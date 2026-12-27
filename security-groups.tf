# Bastion Host Security Group
resource "aws_security_group" "public_sg" {
  name        = "public-sg"
  description = "Allow SSH from trusted administrator IP"
  vpc_id      = aws_vpc.main.id

  tags = merge(local.common_tags, {
    Name = "public-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "public_ssh" {
  security_group_id = aws_security_group.public_sg.id
  cidr_ipv4         = var.admin_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "public_all" {
  security_group_id = aws_security_group.public_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# Private EC2 Security Group
resource "aws_security_group" "private_sg" {
  name        = "private-sg"
  description = "Allow SSH from Bastion Host"
  vpc_id      = aws_vpc.main.id

  tags = merge(local.common_tags, {
    Name = "private-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "private_ssh" {
  security_group_id            = aws_security_group.private_sg.id
  referenced_security_group_id = aws_security_group.public_sg.id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "private_all" {
  security_group_id = aws_security_group.private_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
