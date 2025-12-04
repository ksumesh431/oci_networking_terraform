# ------------------------------------------------------------------------------
# OCI Compartment Module
# Creates a compartment for organizing OCI resources
# ------------------------------------------------------------------------------

resource "oci_identity_compartment" "this" {
  compartment_id = var.parent_compartment_id
  name           = var.compartment_name
  description    = var.compartment_description
  enable_delete  = var.enable_delete

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}
