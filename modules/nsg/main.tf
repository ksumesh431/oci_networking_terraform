# ------------------------------------------------------------------------------
# OCI NSG (Network Security Group) Module
# Creates NSGs and security rules using for_each
# ------------------------------------------------------------------------------

# Create Network Security Groups
resource "oci_core_network_security_group" "this" {
  for_each = var.nsgs

  compartment_id = var.compartment_id
  vcn_id         = var.vcn_id
  display_name   = each.value.display_name

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}

# Create Ingress Security Rules
resource "oci_core_network_security_group_security_rule" "ingress" {
  for_each = { for rule in local.ingress_rules : "${rule.nsg_key}-${rule.rule_key}" => rule }

  network_security_group_id = oci_core_network_security_group.this[each.value.nsg_key].id
  direction                 = "INGRESS"
  protocol                  = each.value.protocol
  description               = lookup(each.value, "description", null)
  source                    = each.value.source
  source_type               = lookup(each.value, "source_type", "CIDR_BLOCK")
  stateless                 = lookup(each.value, "stateless", false)

  dynamic "tcp_options" {
    for_each = each.value.protocol == "6" && lookup(each.value, "tcp_options", null) != null ? [each.value.tcp_options] : []
    content {
      dynamic "destination_port_range" {
        for_each = lookup(tcp_options.value, "destination_port_range", null) != null ? [tcp_options.value.destination_port_range] : []
        content {
          min = destination_port_range.value.min
          max = destination_port_range.value.max
        }
      }
      dynamic "source_port_range" {
        for_each = lookup(tcp_options.value, "source_port_range", null) != null ? [tcp_options.value.source_port_range] : []
        content {
          min = source_port_range.value.min
          max = source_port_range.value.max
        }
      }
    }
  }

  dynamic "udp_options" {
    for_each = each.value.protocol == "17" && lookup(each.value, "udp_options", null) != null ? [each.value.udp_options] : []
    content {
      dynamic "destination_port_range" {
        for_each = lookup(udp_options.value, "destination_port_range", null) != null ? [udp_options.value.destination_port_range] : []
        content {
          min = destination_port_range.value.min
          max = destination_port_range.value.max
        }
      }
      dynamic "source_port_range" {
        for_each = lookup(udp_options.value, "source_port_range", null) != null ? [udp_options.value.source_port_range] : []
        content {
          min = source_port_range.value.min
          max = source_port_range.value.max
        }
      }
    }
  }

  dynamic "icmp_options" {
    for_each = each.value.protocol == "1" && lookup(each.value, "icmp_options", null) != null ? [each.value.icmp_options] : []
    content {
      type = icmp_options.value.type
      code = lookup(icmp_options.value, "code", null)
    }
  }
}

# Create Egress Security Rules
resource "oci_core_network_security_group_security_rule" "egress" {
  for_each = { for rule in local.egress_rules : "${rule.nsg_key}-${rule.rule_key}" => rule }

  network_security_group_id = oci_core_network_security_group.this[each.value.nsg_key].id
  direction                 = "EGRESS"
  protocol                  = each.value.protocol
  description               = lookup(each.value, "description", null)
  destination               = each.value.destination
  destination_type          = lookup(each.value, "destination_type", "CIDR_BLOCK")
  stateless                 = lookup(each.value, "stateless", false)

  dynamic "tcp_options" {
    for_each = each.value.protocol == "6" && lookup(each.value, "tcp_options", null) != null ? [each.value.tcp_options] : []
    content {
      dynamic "destination_port_range" {
        for_each = lookup(tcp_options.value, "destination_port_range", null) != null ? [tcp_options.value.destination_port_range] : []
        content {
          min = destination_port_range.value.min
          max = destination_port_range.value.max
        }
      }
      dynamic "source_port_range" {
        for_each = lookup(tcp_options.value, "source_port_range", null) != null ? [tcp_options.value.source_port_range] : []
        content {
          min = source_port_range.value.min
          max = source_port_range.value.max
        }
      }
    }
  }

  dynamic "udp_options" {
    for_each = each.value.protocol == "17" && lookup(each.value, "udp_options", null) != null ? [each.value.udp_options] : []
    content {
      dynamic "destination_port_range" {
        for_each = lookup(udp_options.value, "destination_port_range", null) != null ? [udp_options.value.destination_port_range] : []
        content {
          min = destination_port_range.value.min
          max = destination_port_range.value.max
        }
      }
      dynamic "source_port_range" {
        for_each = lookup(udp_options.value, "source_port_range", null) != null ? [udp_options.value.source_port_range] : []
        content {
          min = source_port_range.value.min
          max = source_port_range.value.max
        }
      }
    }
  }

  dynamic "icmp_options" {
    for_each = each.value.protocol == "1" && lookup(each.value, "icmp_options", null) != null ? [each.value.icmp_options] : []
    content {
      type = icmp_options.value.type
      code = lookup(icmp_options.value, "code", null)
    }
  }
}

# Local values to flatten ingress and egress rules
locals {
  ingress_rules = flatten([
    for nsg_key, nsg in var.nsgs : [
      for rule_key, rule in lookup(nsg, "ingress_rules", {}) : merge(rule, {
        nsg_key  = nsg_key
        rule_key = rule_key
      })
    ]
  ])

  egress_rules = flatten([
    for nsg_key, nsg in var.nsgs : [
      for rule_key, rule in lookup(nsg, "egress_rules", {}) : merge(rule, {
        nsg_key  = nsg_key
        rule_key = rule_key
      })
    ]
  ])
}
