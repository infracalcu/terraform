# Get AWS Availability Zone data with Terraform

This demo uses Terraform's `aws_availability_zones` data source to read the Availability Zones available to the AWS account in **us-east-1**. It only reads AWS information; it does **not** create or change AWS resources.

## What data does Terraform read?

Terraform queries the zones whose state is `available` and displays:

- Availability Zone names
- Number of available zones
- Stable Availability Zone IDs
- Availability Zone group names returned by AWS
- The AWS region queried

Zone names can vary between AWS accounts. Use the stable zone IDs when comparing physical Availability Zones across accounts.

## Run the demo

Configure AWS credentials with permission to describe Availability Zones, then run these commands from the `terraform/terraform` directory:

```sh
terraform init
terraform plan
terraform apply
```

Review the plan and type `yes` to approve the apply. No AWS infrastructure is added or changed. Terraform stores local state in `terraform.tfstate` in this directory; the state file is ignored by Git.

To display the outputs again after applying, run:

```sh
terraform output
```
