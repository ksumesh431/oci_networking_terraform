# ------------------------------------------------------------------------------
# OCI Provider Configuration
# ------------------------------------------------------------------------------

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0.0"
    }
  }

  # ===========================================================================
  # Remote Backend Configuration (OCI Object Storage)
  # Uncomment below to enable remote state storage for team collaboration.
  # Prerequisites:
  #   1. Create an OCI Object Storage bucket
  #   2. Create a Customer Secret Key (Identity → Users → Customer Secret Keys)
  #   3. Set environment variables:
  #      export AWS_ACCESS_KEY_ID="<customer_secret_key_id>"
  #      export AWS_SECRET_ACCESS_KEY="<customer_secret_key>"
  # Note: Terraform's S3 backend uses AWS environment variables even for OCI.
  # ===========================================================================
  # backend "s3" {
  #   bucket                      = "terraform-state-bucket"
  #   key                         = "envs/test/terraform.tfstate"
  #   region                      = "us-ashburn-1"
  #   endpoint                    = "https://<namespace>.compat.objectstorage.us-ashburn-1.oraclecloud.com"
  #   skip_region_validation      = true
  #   skip_credentials_validation = true
  #   skip_metadata_api_check     = true
  #   force_path_style            = true
  # }
}

# Configure the OCI Provider
provider "oci" {
  tenancy_ocid     = var.tenancy_ocid
  user_ocid        = var.user_ocid
  fingerprint      = var.fingerprint
  private_key_path = var.private_key_path
  region           = var.region
}
