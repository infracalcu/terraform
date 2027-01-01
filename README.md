# Get AWS Identity and Region Data with Terraform

This demo uses Terraform data sources to read the active AWS account, IAM identity, and configured AWS region. It does not create AWS resources.

## Prerequisites

- Terraform installed
- AWS credentials configured
- AWS CLI profile or environment variables available to Terraform

## Data Sources

- `aws_caller_identity` reads the AWS account ID, identity ARN, and AWS user ID.
- `aws_region` reads the configured region name and description.

The provider uses `us-east-1` by default.

## Deploy and Verify

Run the following commands from the `terraform/terraform` directory:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Review the plan and enter `yes` when prompted. After the apply completes, view the outputs:

```bash
terraform output
```
