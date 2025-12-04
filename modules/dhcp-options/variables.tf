# ------------------------------------------------------------------------------
# DHCP Options Module Variables
# ------------------------------------------------------------------------------

variable "compartment_id" {
  description = "OCID of the compartment where DHCP options will be created"
  type        = string
}

variable "vcn_id" {
  description = "OCID of the VCN for DHCP options"
  type        = string
}

variable "dhcp_options_display_name" {
  description = "Display name for the DHCP options"
  type        = string
  default     = "custom-dhcp-options"
}

variable "dns_server_type" {
  description = "DNS server type: VcnLocalPlusInternet, CustomDnsServer, or VcnLocal"
  type        = string
  default     = "VcnLocalPlusInternet"
  # VcnLocalPlusInternet: VCN's internal DNS + internet DNS (recommended)
  # VcnLocal: Only VCN's internal DNS (no internet resolution)
  # CustomDnsServer: Use custom DNS servers (requires custom_dns_servers)
}

variable "search_domain_names" {
  description = "Optional list of search domain names for DNS resolution"
  type        = list(string)
  default     = null
}

variable "freeform_tags" {
  description = "Freeform tags for DHCP options"
  type        = map(string)
  default     = {}
}

variable "defined_tags" {
  description = "Defined tags for DHCP options"
  type        = map(string)
  default     = {}
}
