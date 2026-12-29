# Get AWS identity and region data with Terraform

This demo uses Terraform data sources to read details about the AWS identity running Terraform and the AWS region configured in the provider. It does **not** create AWS resources.

## What data does Terraform read?

- `aws_caller_identity` looks up the current AWS account ID, identity ARN, and AWS user ID.
- `aws_region` looks up the configured region's name and description. In this demo, the provider is set to **us-east-1**.

Terraform displays these values as outputs after a successful apply.

## Run the demo

Configure AWS credentials, then run these commands from the `terraform/terraform` directory:

```shell
terraform init
terraform apply
```

Review the plan and type `yes` to approve. The data sources only read AWS information; no infrastructure is added or changed.
