# ------------------------------------------------------------------------------
# Routing Module Outputs
# ------------------------------------------------------------------------------

output "internet_gateway_id" {
  description = "OCID of the Internet Gateway"
  value       = var.create_internet_gateway ? oci_core_internet_gateway.this[0].id : null
}

output "nat_gateway_id" {
  description = "OCID of the NAT Gateway"
  value       = var.create_nat_gateway ? oci_core_nat_gateway.this[0].id : null
}

output "service_gateway_id" {
  description = "OCID of the Service Gateway"
  value       = var.create_service_gateway ? oci_core_service_gateway.this[0].id : null
}

output "route_table_ids" {
  description = "Map of route table names to their OCIDs"
  value       = { for k, v in oci_core_route_table.this : k => v.id }
}

output "route_tables" {
  description = "Full route table objects"
  value       = oci_core_route_table.this
}
