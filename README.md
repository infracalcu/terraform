# AWS EC2 with Terraform

This project uses Terraform to deploy an encrypted Amazon Linux 2023 EC2 instance. Configuration values are defined in `terraform/terraform/variables.tf` and `terraform/terraform/terraform.tfvars`.

## Resources

- Amazon Linux 2023 AMI lookup
- EC2 instance using the selected instance type
- Encrypted GP3 root volume
- Project, environment, owner, and cost-center tags

## Prerequisites

- Terraform 1.15 or later
- AWS CLI and configured AWS credentials
- Permission to create EC2 instances

## Deploy and Verify

From the repository root, enter the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Deploy the infrastructure:

```bash
terraform apply
```

Retrieve the EC2 public IP:

```bash
terraform output -raw ec2_public_ip
```

Retrieve all outputs:

```bash
terraform output
```

Outputs include the EC2 instance ID, public IP, private IP, and selected AMI ID.
