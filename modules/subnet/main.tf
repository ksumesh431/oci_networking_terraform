# ------------------------------------------------------------------------------
# OCI Subnet Module
# Creates subnets using for_each for flexibility
# ------------------------------------------------------------------------------

resource "oci_core_subnet" "this" {
  for_each = var.subnets

  compartment_id             = var.compartment_id
  vcn_id                     = var.vcn_id
  cidr_block                 = each.value.cidr_block
  display_name               = each.value.display_name
  dns_label                  = lookup(each.value, "dns_label", null)
  prohibit_public_ip_on_vnic = lookup(each.value, "is_private", false)
  prohibit_internet_ingress  = lookup(each.value, "is_private", false)
  route_table_id             = lookup(each.value, "route_table_id", null)
  security_list_ids          = lookup(each.value, "security_list_ids", null)
  dhcp_options_id            = lookup(each.value, "dhcp_options_id", null)
  availability_domain        = lookup(each.value, "availability_domain", null)

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}
