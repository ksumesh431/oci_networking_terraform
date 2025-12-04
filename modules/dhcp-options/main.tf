# ------------------------------------------------------------------------------
# OCI DHCP Options Module
# Creates custom DHCP options for DNS configuration
# ------------------------------------------------------------------------------

resource "oci_core_dhcp_options" "this" {
  compartment_id = var.compartment_id
  vcn_id         = var.vcn_id
  display_name   = var.dhcp_options_display_name

  # VcnLocalPlusInternet: Use VCN's internal DNS + internet DNS for external resolution
  options {
    type        = "DomainNameServer"
    server_type = var.dns_server_type
  }

  # Optional: Custom search domain for DNS resolution
  dynamic "options" {
    for_each = var.search_domain_names != null ? [1] : []
    content {
      type                = "SearchDomain"
      search_domain_names = var.search_domain_names
    }
  }

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}
