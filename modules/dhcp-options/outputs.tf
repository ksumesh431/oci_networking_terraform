# ------------------------------------------------------------------------------
# DHCP Options Module Outputs
# ------------------------------------------------------------------------------

output "dhcp_options_id" {
  description = "OCID of the custom DHCP options"
  value       = oci_core_dhcp_options.this.id
}
