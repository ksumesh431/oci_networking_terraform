# ------------------------------------------------------------------------------
# Test Environment - Main Configuration
# Calls all modules to create OCI networking infrastructure
# ------------------------------------------------------------------------------

# Note: Most locals are defined in locals.tf
# This local is kept here as it depends on module outputs
locals {
  # Use created compartment ID or existing one
  compartment_id = var.create_compartment ? module.compartment[0].compartment_id : var.existing_compartment_id
}

# ==============================================================================
# Compartment Module
# ==============================================================================
module "compartment" {
  count  = var.create_compartment ? 1 : 0
  source = "../../modules/compartment"

  compartment_name        = var.compartment_name
  compartment_description = var.compartment_description
  parent_compartment_id   = var.parent_compartment_id != "" ? var.parent_compartment_id : var.tenancy_ocid

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}

# ==============================================================================
# VCN Module
# ==============================================================================
module "vcn" {
  source = "../../modules/vcn"

  compartment_id   = local.compartment_id
  vcn_cidr_blocks  = var.vcn_cidr_blocks
  vcn_display_name = var.vcn_display_name
  vcn_dns_label    = var.vcn_dns_label
  is_ipv6enabled   = var.is_ipv6enabled

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}


# ==============================================================================
# DHCP Options Module
# ==============================================================================
module "dhcp_options" {
  source = "../../modules/dhcp-options"

  compartment_id            = local.compartment_id
  vcn_id                    = module.vcn.vcn_id
  dhcp_options_display_name = var.dhcp_options_display_name
  dns_server_type           = var.dns_server_type

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}


# ==============================================================================
# Routing Module (Gateways and Route Tables)
# ==============================================================================
module "routing" {
  source = "../../modules/routing"

  compartment_id = local.compartment_id
  vcn_id         = module.vcn.vcn_id

  # Internet Gateway
  create_internet_gateway       = var.create_internet_gateway
  internet_gateway_display_name = var.internet_gateway_display_name

  # NAT Gateway
  create_nat_gateway       = var.create_nat_gateway
  nat_gateway_display_name = var.nat_gateway_display_name

  # Service Gateway
  create_service_gateway       = var.create_service_gateway
  service_gateway_display_name = var.service_gateway_display_name

  # Route Tables
  route_tables = var.route_tables

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}

# ==============================================================================
# Subnet Module
# ==============================================================================
module "subnet" {
  source = "../../modules/subnet"

  compartment_id = local.compartment_id
  vcn_id         = module.vcn.vcn_id

  # Transform subnets from locals to include route table IDs
  subnets = {
    for k, v in local.subnets : k => merge(v, {
      route_table_id = lookup(v, "route_table_key", null) != null ? module.routing.route_table_ids[v.route_table_key] : null
    })
  }

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags

  depends_on = [module.routing]
}

# ==============================================================================
# NSG Module
# ==============================================================================
module "nsg" {
  source = "../../modules/nsg"

  compartment_id = local.compartment_id
  vcn_id         = module.vcn.vcn_id
  nsgs           = local.nsgs # Uses computed NSGs from locals.tf

  freeform_tags = var.freeform_tags
  defined_tags  = var.defined_tags
}
