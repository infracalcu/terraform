

output "availability_zones" {
  description = "Names of the currently available Availability Zones in the configured region."
  value       = data.aws_availability_zones.available.names
}

output "availability_zones_count" {
  description = "Number of currently available Availability Zones in the configured region."
  value       = length(data.aws_availability_zones.available.names)
}

output "availability_zone_ids" {
  description = "Stable IDs of the currently available Availability Zones."
  value       = data.aws_availability_zones.available.zone_ids
}

output "availability_zone_group_names" {
  description = "Availability Zone group names returned by AWS."
  value       = data.aws_availability_zones.available.group_names
}

output "availability_zones_region" {
  description = "AWS region queried for Availability Zones."
  value       = data.aws_availability_zones.available.id
}
