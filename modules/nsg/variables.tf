# ------------------------------------------------------------------------------
# NSG Module Variables
# ------------------------------------------------------------------------------

variable "compartment_id" {
  description = "OCID of the compartment where NSGs will be created"
  type        = string
}

variable "vcn_id" {
  description = "OCID of the VCN where NSGs will be created"
  type        = string
}

variable "nsgs" {
  description = "Map of NSG configurations with ingress and egress rules"
  type = map(object({
    display_name = string
    ingress_rules = optional(map(object({
      protocol    = string # 6=TCP, 17=UDP, 1=ICMP, all=all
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

variable "freeform_tags" {
  description = "Freeform tags for the NSGs"
  type        = map(string)
  default     = {}
}

variable "defined_tags" {
  description = "Defined tags for the NSGs"
  type        = map(string)
  default     = {}
}
