# ------------------------------------------------------------------------------
# Test Environment Variables
# All variables are defined here and values come from terraform.tfvars
# ------------------------------------------------------------------------------

# ==============================================================================
# OCI Provider Variables
# ==============================================================================
variable "tenancy_ocid" {
  description = "OCID of the tenancy"
  type        = string
}

variable "user_ocid" {
  description = "OCID of the user"
  type        = string
}

variable "fingerprint" {
  description = "Fingerprint of the API key"
  type        = string
}

variable "private_key_path" {
  description = "Path to the private key file"
  type        = string
}

variable "region" {
  description = "OCI region"
  type        = string
}

# ==============================================================================
# Compartment Variables
# ==============================================================================
variable "create_compartment" {
  description = "Whether to create a new compartment"
  type        = bool
  default     = false
}

variable "compartment_name" {
  description = "Name of the compartment to create"
  type        = string
  default     = ""
}

variable "compartment_description" {
  description = "Description of the compartment"
  type        = string
  default     = "Compartment created by Terraform"
}

variable "parent_compartment_id" {
  description = "OCID of the parent compartment (use tenancy OCID for root level)"
  type        = string
  default     = ""
}

variable "existing_compartment_id" {
  description = "OCID of an existing compartment to use (if not creating new)"
  type        = string
  default     = ""
}

# ==============================================================================
# VCN Variables
# ==============================================================================
variable "vcn_cidr_blocks" {
  description = "List of CIDR blocks for the VCN"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "vcn_display_name" {
  description = "Display name for the VCN"
  type        = string
}

variable "vcn_dns_label" {
  description = "DNS label for the VCN"
  type        = string
}

variable "is_ipv6enabled" {
  description = "Whether IPv6 is enabled for the VCN"
  type        = bool
  default     = false
}

variable "enable_delete_protection" {
  description = "Enable delete protection to prevent accidental VCN deletion. Set to true in production."
  type        = bool
  default     = false
}

# ==============================================================================
# DHCP Options Variables
# ==============================================================================
variable "dhcp_options_display_name" {
  description = "Display name for DHCP options"
  type        = string
  default     = "custom-dhcp-options"
}

variable "dns_server_type" {
  description = "DNS server type: VcnLocalPlusInternet (recommended), VcnLocal, or CustomDnsServer"
  type        = string
  default     = "VcnLocalPlusInternet"
}

# ==============================================================================
# Subnet CIDR Variables (used by locals.tf to compute configs)
# ==============================================================================
variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_app_subnet_cidr" {
  description = "CIDR block for private app subnet"
  type        = string
  default     = "10.0.10.0/24"
}

variable "private_db_subnet_cidr" {
  description = "CIDR block for private DB subnet"
  type        = string
  default     = "10.0.20.0/24"
}

# ==============================================================================
# Routing Variables
# ==============================================================================
variable "create_internet_gateway" {
  description = "Whether to create an Internet Gateway"
  type        = bool
  default     = true
}

variable "internet_gateway_display_name" {
  description = "Display name for the Internet Gateway"
  type        = string
  default     = "internet-gateway"
}

variable "create_nat_gateway" {
  description = "Whether to create a NAT Gateway"
  type        = bool
  default     = true
}

variable "nat_gateway_display_name" {
  description = "Display name for the NAT Gateway"
  type        = string
  default     = "nat-gateway"
}

variable "create_service_gateway" {
  description = "Whether to create a Service Gateway"
  type        = bool
  default     = true
}

variable "service_gateway_display_name" {
  description = "Display name for the Service Gateway"
  type        = string
  default     = "service-gateway"
}

variable "route_tables" {
  description = "Map of route table configurations"
  type = map(object({
    display_name = string
    route_rules = optional(list(object({
      description         = optional(string)
      destination         = string
      destination_type    = optional(string, "CIDR_BLOCK")
      network_entity_type = string
      network_entity_id   = optional(string)
    })), [])
  }))
  default = {}
}

# ==============================================================================
# Subnet Variables
# ==============================================================================
variable "subnets" {
  description = "Map of subnet configurations"
  type = map(object({
    cidr_block          = string
    display_name        = string
    dns_label           = optional(string)
    is_private          = optional(bool, false)
    route_table_key     = optional(string)
    security_list_ids   = optional(list(string))
    dhcp_options_id     = optional(string)
    availability_domain = optional(string)
  }))
  default = {}
}

# ==============================================================================
# NSG Variables
# ==============================================================================
variable "nsgs" {
  description = "Map of NSG configurations with ingress and egress rules"
  type = map(object({
    display_name = string
    ingress_rules = optional(map(object({
      protocol    = string
      source      = string
      source_type = optional(string, "CIDR_BLOCK")
      description = optional(string)
      stateless   = optional(bool, false)
      tcp_options = optional(object({
        destination_port_range = optional(object({
          min = number
          max = number
        }))
        source_port_range = optional(object({
          min = number
          max = number
        }))
      }))
      udp_options = optional(object({
        destination_port_range = optional(object({
          min = number
          max = number
        }))
        source_port_range = optional(object({
          min = number
          max = number
        }))
      }))
      icmp_options = optional(object({
        type = number
        code = optional(number)
      }))
    })), {})
    egress_rules = optional(map(object({
      protocol         = string
      destination      = string
      destination_type = optional(string, "CIDR_BLOCK")
      description      = optional(string)
      stateless        = optional(bool, false)
      tcp_options = optional(object({
        destination_port_range = optional(object({
          min = number
          max = number
        }))
        source_port_range = optional(object({
          min = number
          max = number
        }))
      }))
      udp_options = optional(object({
        destination_port_range = optional(object({
          min = number
          max = number
        }))
        source_port_range = optional(object({
          min = number
          max = number
        }))
      }))
      icmp_options = optional(object({
        type = number
        code = optional(number)
      }))
    })), {})
  }))
  default = {}
}

# ==============================================================================
# Common Tags
# ==============================================================================
variable "freeform_tags" {
  description = "Freeform tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "defined_tags" {
  description = "Defined tags to apply to all resources"
  type        = map(string)
  default     = {}
}
