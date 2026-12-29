# Read default VPC data with Terraform

This demo uses the AWS provider's `aws_vpc` data source to look up the default VPC in **us-east-1**. It reads existing AWS information and does **not** create or change AWS infrastructure.

## What data does Terraform read?

Terraform looks up the default VPC and displays these attributes as outputs:

- VPC ID
- VPC ARN and owning AWS account ID
- CIDR block
- AWS region
- Main route table ID
- Instance tenancy
- DNS hostname and DNS resolution settings
- Associated DHCP options set
- VPC tags

## Run the demo

Configure AWS credentials with access to describe VPCs, then run these commands from the `terraform/terraform` directory:

```sh
terraform init
terraform plan
terraform apply
```

Review the plan and type `yes` to approve the apply. Terraform saves its local state in `terraform.tfstate` in this directory; the state file is ignored by Git.

To print the outputs again later, run:

```sh
terraform output
```
