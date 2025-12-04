# ------------------------------------------------------------------------------
# Subnet Module Variables
# ------------------------------------------------------------------------------

variable "compartment_id" {
  description = "OCID of the compartment where subnets will be created"
  type        = string
}

variable "vcn_id" {
  description = "OCID of the VCN where subnets will be created"
  type        = string
}

variable "subnets" {
  description = "Map of subnet configurations"
  type = map(object({
    cidr_block          = string
    display_name        = string
    dns_label           = optional(string)
    is_private          = optional(bool, false)
    route_table_id      = optional(string)
    security_list_ids   = optional(list(string))
    dhcp_options_id     = optional(string)
    availability_domain = optional(string)
  }))
  default = {}
}

variable "freeform_tags" {
  description = "Freeform tags for the subnets"
  type        = map(string)
  default     = {}
}

variable "defined_tags" {
  description = "Defined tags for the subnets"
  type        = map(string)
  default     = {}
}
