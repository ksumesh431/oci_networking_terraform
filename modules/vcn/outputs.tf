# ------------------------------------------------------------------------------
# VCN Module Outputs
# ------------------------------------------------------------------------------

output "vcn_id" {
  description = "OCID of the created VCN"
  value       = oci_core_vcn.this.id
}

output "vcn_cidr_blocks" {
  description = "CIDR blocks of the VCN"
  value       = oci_core_vcn.this.cidr_blocks
}

output "default_route_table_id" {
  description = "OCID of the default route table"
  value       = oci_core_vcn.this.default_route_table_id
}

output "default_security_list_id" {
  description = "OCID of the default security list"
  value       = oci_core_vcn.this.default_security_list_id
}

output "default_dhcp_options_id" {
  description = "OCID of the default DHCP options"
  value       = oci_core_vcn.this.default_dhcp_options_id
}
