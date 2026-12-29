# terraform

# AWS VPC with Bastion Host

Terraform configuration for an AWS demo environment in `us-east-1`. It creates a VPC with public and private subnets, an internet gateway, an EC2 bastion host, and a private EC2 instance.

## Prerequisites

- Terraform 1.7+
- AWS CLI configured with valid credentials
- An existing EC2 key pair in `us-east-1`

## Deploy

```bash
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

Set the required variables interactively, or add them to `terraform.tfvars`:

```hcl
admin_cidr    = "YOUR_PUBLIC_IP/32"
key_pair_name = "YOUR_KEY_PAIR_NAME"
```

## Destroy

```bash
terraform destroy
```
