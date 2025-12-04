# ------------------------------------------------------------------------------
# OCI VCN Module
# Creates a Virtual Cloud Network with configurable CIDR and DNS settings
# ------------------------------------------------------------------------------

resource "oci_core_vcn" "this" {
  compartment_id = var.compartment_id
  cidr_blocks    = var.vcn_cidr_blocks
  display_name   = var.vcn_display_name
  dns_label      = var.vcn_dns_label
  is_ipv6enabled = var.is_ipv6enabled

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags

  # Lifecycle rule to prevent accidental deletion of VCN
  # For production: change 'prevent_destroy = false' to 'prevent_destroy = true'
  # Note: prevent_destroy must be a literal value, not a variable
  lifecycle {
    prevent_destroy = false
  }
}

