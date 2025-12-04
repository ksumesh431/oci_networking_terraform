# ------------------------------------------------------------------------------
# Compartment Module Outputs
# ------------------------------------------------------------------------------

output "compartment_id" {
  description = "OCID of the created compartment"
  value       = oci_identity_compartment.this.id
}

output "compartment_name" {
  description = "Name of the created compartment"
  value       = oci_identity_compartment.this.name
}
