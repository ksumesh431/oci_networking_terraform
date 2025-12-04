# ------------------------------------------------------------------------------
# Test Environment Outputs
# ------------------------------------------------------------------------------

# Compartment
output "compartment_id" {
  description = "OCID of the compartment being used"
  value       = local.compartment_id
}

# VCN
output "vcn_id" {
  description = "OCID of the VCN"
  value       = module.vcn.vcn_id
}

output "vcn_cidr_blocks" {
  description = "CIDR blocks of the VCN"
  value       = module.vcn.vcn_cidr_blocks
}

# Gateways
output "internet_gateway_id" {
  description = "OCID of the Internet Gateway"
  value       = module.routing.internet_gateway_id
}

output "nat_gateway_id" {
  description = "OCID of the NAT Gateway"
  value       = module.routing.nat_gateway_id
}

output "service_gateway_id" {
  description = "OCID of the Service Gateway"
  value       = module.routing.service_gateway_id
}

# Route Tables
output "route_table_ids" {
  description = "Map of route table names to their OCIDs"
  value       = module.routing.route_table_ids
}

# Subnets
output "subnet_ids" {
  description = "Map of subnet names to their OCIDs"
  value       = module.subnet.subnet_ids
}

# NSGs
output "nsg_ids" {
  description = "Map of NSG names to their OCIDs"
  value       = module.nsg.nsg_ids
}

# DHCP Options
output "dhcp_options_id" {
  description = "OCID of the custom DHCP options"
  value       = module.dhcp_options.dhcp_options_id
}
