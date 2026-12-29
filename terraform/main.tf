data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  provider    = aws.us_east
  owners      = ["137112412989"]
  name_regex  = "^al2023-ami-2023\\..*-kernel-6\\.18-x86_64$"

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "amazon_linux_2023" {
  provider      = aws.us_east
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = "t2.micro"
}
