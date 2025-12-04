# ------------------------------------------------------------------------------
# Compartment Module Variables
# ------------------------------------------------------------------------------

variable "compartment_name" {
  description = "Name of the compartment"
  type        = string
}

variable "compartment_description" {
  description = "Description of the compartment"
  type        = string
  default     = "Compartment created by Terraform"
}

variable "parent_compartment_id" {
  description = "OCID of the parent compartment (use tenancy OCID for root level)"
  type        = string
}

variable "enable_delete" {
  description = "Whether to enable compartment deletion on destroy"
  type        = bool
  default     = true
}

variable "freeform_tags" {
  description = "Freeform tags for the compartment"
  type        = map(string)
  default     = {}
}

variable "defined_tags" {
  description = "Defined tags for the compartment"
  type        = map(string)
  default     = {}
}
