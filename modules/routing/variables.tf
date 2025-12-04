# ------------------------------------------------------------------------------
# Routing Module Variables
# ------------------------------------------------------------------------------

variable "compartment_id" {
  description = "OCID of the compartment where routing resources will be created"
  type        = string
}

variable "vcn_id" {
  description = "OCID of the VCN where routing resources will be created"
  type        = string
}

# Internet Gateway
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

variable "internet_gateway_enabled" {
  description = "Whether the Internet Gateway is enabled"
  type        = bool
  default     = true
}

# NAT Gateway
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

variable "nat_gateway_block_traffic" {
  description = "Whether to block traffic through the NAT Gateway"
  type        = bool
  default     = false
}

# Service Gateway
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

# Route Tables
variable "route_tables" {
  description = "Map of route table configurations"
  type = map(object({
    display_name = string
    route_rules = optional(list(object({
      description         = optional(string)
      destination         = string
      destination_type    = optional(string, "CIDR_BLOCK")
      network_entity_type = string # internet_gateway, nat_gateway, service_gateway, or custom
      network_entity_id   = optional(string)
    })), [])
  }))
  default = {}
}

variable "freeform_tags" {
  description = "Freeform tags for routing resources"
  type        = map(string)
  default     = {}
}

variable "defined_tags" {
  description = "Defined tags for routing resources"
  type        = map(string)
  default     = {}
}
