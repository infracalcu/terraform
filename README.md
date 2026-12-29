# Find an Amazon Linux AMI with Terraform

This demo shows how Terraform can **look up existing information in AWS** with a data source, then use that information to create a resource.

## What data does Terraform find?

The `aws_ami` data source searches in **us-east-1** for the most recent Amazon Linux 2023 image owned by Amazon. It filters for EBS-backed, HVM, x86_64 images and returns the matching AMI's ID.

That ID is exposed as the `amzon_linux_2023_ami_id` output and used by the EC2 instance configuration. The demo creates one `t2.micro` instance from the selected image.

## Run the demo

With AWS credentials configured, run these commands from the `terraform` directory:

```shell
terraform init
terraform apply
```

Review the plan and type `yes` to approve. Applying creates an AWS resource and may incur charges.

## Screenshots

![Terraform initialization](assets/1.png)

![Terraform apply showing the AMI ID output](assets/2.png)
