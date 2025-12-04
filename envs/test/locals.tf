# ------------------------------------------------------------------------------
# Local Values - CIDR resolution and computed configurations
# Maps friendly names to actual CIDR values
# ------------------------------------------------------------------------------

locals {
  # ===========================================================================
  # CIDR Lookup Map - Maps friendly names to actual CIDRs
  # Used to resolve source/destination in NSG rules
  # ===========================================================================
  cidr_lookup = {
    "anywhere"           = "0.0.0.0/0"
    "vcn"                = var.vcn_cidr_blocks[0]
    "public-subnet"      = var.public_subnet_cidr
    "private-app-subnet" = var.private_app_subnet_cidr
    "private-db-subnet"  = var.private_db_subnet_cidr
  }

  # ===========================================================================
  # Computed Subnets - Built from tfvars values
  # ===========================================================================
  subnets = {
    "public-subnet" = {
      cidr_block      = var.public_subnet_cidr
      display_name    = "public-subnet"
      dns_label       = "public"
      is_private      = false
      route_table_key = "public"
    }
    "private-app-subnet" = {
      cidr_block      = var.private_app_subnet_cidr
      display_name    = "private-app-subnet"
      dns_label       = "privateapp"
      is_private      = true
      route_table_key = "private"
    }
    "private-db-subnet" = {
      cidr_block      = var.private_db_subnet_cidr
      display_name    = "private-db-subnet"
      dns_label       = "privatedb"
      is_private      = true
      route_table_key = "private"
    }
  }

  # ===========================================================================
  # Computed NSGs - Resolves friendly names to actual CIDRs
  # ===========================================================================
  nsgs = {
    for nsg_key, nsg in var.nsgs : nsg_key => {
      display_name = nsg.display_name

      # Resolve ingress rule sources
      ingress_rules = {
        for rule_key, rule in lookup(nsg, "ingress_rules", {}) : rule_key => merge(rule, {
          # Lookup source: if it's in cidr_lookup, use that; otherwise use raw value
          source = lookup(local.cidr_lookup, rule.source, rule.source)
        })
      }

      # Resolve egress rule destinations
      egress_rules = {
        for rule_key, rule in lookup(nsg, "egress_rules", {}) : rule_key => merge(rule, {
          # Lookup destination: if it's in cidr_lookup, use that; otherwise use raw value
          destination = lookup(local.cidr_lookup, rule.destination, rule.destination)
        })
      }
    }
  }
}
