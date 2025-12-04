# ------------------------------------------------------------------------------
# OCI Routing Module
# Creates Internet Gateway, NAT Gateway, Service Gateway, and Route Tables
# ------------------------------------------------------------------------------

# Data source for OCI services (needed for Service Gateway)
data "oci_core_services" "all_services" {
  filter {
    name   = "name"
    values = ["All .* Services In Oracle Services Network"]
    regex  = true
  }
}

# Internet Gateway
resource "oci_core_internet_gateway" "this" {
  count = var.create_internet_gateway ? 1 : 0

  compartment_id = var.compartment_id
  vcn_id         = var.vcn_id
  display_name   = var.internet_gateway_display_name
  enabled        = var.internet_gateway_enabled

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}

# NAT Gateway
resource "oci_core_nat_gateway" "this" {
  count = var.create_nat_gateway ? 1 : 0

  compartment_id = var.compartment_id
  vcn_id         = var.vcn_id
  display_name   = var.nat_gateway_display_name
  block_traffic  = var.nat_gateway_block_traffic

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}

# Service Gateway
resource "oci_core_service_gateway" "this" {
  count = var.create_service_gateway ? 1 : 0

  compartment_id = var.compartment_id
  vcn_id         = var.vcn_id
  display_name   = var.service_gateway_display_name

  services {
    service_id = data.oci_core_services.all_services.services[0].id
  }

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}

# Route Tables
resource "oci_core_route_table" "this" {
  for_each = var.route_tables

  compartment_id = var.compartment_id
  vcn_id         = var.vcn_id
  display_name   = each.value.display_name

  dynamic "route_rules" {
    for_each = lookup(each.value, "route_rules", [])
    content {
      description      = lookup(route_rules.value, "description", null)
      destination      = route_rules.value.destination
      destination_type = lookup(route_rules.value, "destination_type", "CIDR_BLOCK")
      network_entity_id = route_rules.value.network_entity_type == "internet_gateway" ? (
        var.create_internet_gateway ? oci_core_internet_gateway.this[0].id : route_rules.value.network_entity_id
        ) : route_rules.value.network_entity_type == "nat_gateway" ? (
        var.create_nat_gateway ? oci_core_nat_gateway.this[0].id : route_rules.value.network_entity_id
        ) : route_rules.value.network_entity_type == "service_gateway" ? (
        var.create_service_gateway ? oci_core_service_gateway.this[0].id : route_rules.value.network_entity_id
      ) : route_rules.value.network_entity_id
    }
  }

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}
