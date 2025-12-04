# ------------------------------------------------------------------------------
# Subnet Module Outputs
# ------------------------------------------------------------------------------

output "subnet_ids" {
  description = "Map of subnet names to their OCIDs"
  value       = { for k, v in oci_core_subnet.this : k => v.id }
}

output "subnet_cidr_blocks" {
  description = "Map of subnet names to their CIDR blocks"
  value       = { for k, v in oci_core_subnet.this : k => v.cidr_block }
}

output "subnets" {
  description = "Full subnet objects"
  value       = oci_core_subnet.this
}
