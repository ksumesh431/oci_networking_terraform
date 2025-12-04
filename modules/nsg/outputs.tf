# ------------------------------------------------------------------------------
# NSG Module Outputs
# ------------------------------------------------------------------------------

output "nsg_ids" {
  description = "Map of NSG names to their OCIDs"
  value       = { for k, v in oci_core_network_security_group.this : k => v.id }
}

output "nsgs" {
  description = "Full NSG objects"
  value       = oci_core_network_security_group.this
}
