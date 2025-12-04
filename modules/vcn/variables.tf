# ------------------------------------------------------------------------------
# VCN Module Variables
# ------------------------------------------------------------------------------

variable "compartment_id" {
  description = "OCID of the compartment where VCN will be created"
  type        = string
}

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
  description = "DNS label for the VCN (must be unique within tenancy)"
  type        = string
}

variable "is_ipv6enabled" {
  description = "Whether IPv6 is enabled for the VCN"
  type        = bool
  default     = false
}

variable "freeform_tags" {
  description = "Freeform tags for the VCN"
  type        = map(string)
  default     = {}
}

variable "defined_tags" {
  description = "Defined tags for the VCN"
  type        = map(string)
  default     = {}
}

variable "enable_delete_protection" {
  description = "Enable delete protection to prevent accidental VCN deletion. Set to true in production."
  type        = bool
  default     = false
}
