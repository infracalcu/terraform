output "vpc_id" {
  description = "ID of the default VPC."
  value       = data.aws_vpc.default.id
}

output "vpc_cidr_block" {
  description = "IPv4 CIDR block of the default VPC."
  value       = data.aws_vpc.default.cidr_block
}

output "vpc_arn" {
  description = "ARN of the default VPC."
  value       = data.aws_vpc.default.arn
}

output "vpc_owner_id" {
  description = "AWS account ID that owns the default VPC."
  value       = data.aws_vpc.default.owner_id
}

output "vpc_region" {
  description = "AWS region containing the default VPC."
  value       = data.aws_vpc.default.region
}

output "vpc_main_route_table_id" {
  description = "ID of the default VPC's main route table."
  value       = data.aws_vpc.default.main_route_table_id
}

output "vpc_instance_tenancy" {
  description = "Instance tenancy setting for the default VPC."
  value       = data.aws_vpc.default.instance_tenancy
}

output "vpc_enable_dns_hostnames" {
  description = "Whether DNS hostnames are enabled for the default VPC."
  value       = data.aws_vpc.default.enable_dns_hostnames
}

output "vpc_enable_dns_support" {
  description = "Whether DNS resolution is enabled for the default VPC."
  value       = data.aws_vpc.default.enable_dns_support
}

output "vpc_dhcp_options_id" {
  description = "ID of the DHCP options set associated with the default VPC."
  value       = data.aws_vpc.default.dhcp_options_id
}

output "vpc_tags" {
  description = "Tags associated with the default VPC."
  value       = data.aws_vpc.default.tags
}
