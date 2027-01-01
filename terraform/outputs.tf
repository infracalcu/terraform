output "ec2_instance_id" {
  description = "The EC2 instance ID."
  value       = aws_instance.web.id
}

output "ec2_public_ip" {
  description = "The public IP address."
  value       = aws_instance.web.public_ip
}

output "ec2_private_ip" {
  description = "The private IP address."
  value       = aws_instance.web.private_ip
}

output "ami_id" {
  description = "The Amazon Linux 2023 AMI ID."
  value       = data.aws_ami.amazon_linux_2023.id
}
