# ==============================================================================
# TERRAFORM.TFVARS - Single Source of Truth
# All configuration values for the test environment
# ==============================================================================

# ==============================================================================
# OCI Provider Configuration
# ==============================================================================
tenancy_ocid     = "ocid1.tenancy.oc1..aaaaaaaae"
user_ocid        = "ocid1.user.oc1..aaaaaaaa"
fingerprint      = "0e:af"
private_key_path = "~/.oci/oci_api_key.pem"
region           = "us-ashburn-1"

# ==============================================================================
# Compartment Configuration
# Option 1: create_compartment=true  → Terraform creates & manages it (recommended)
# Option 2: create_compartment=false → Uses existing_compartment_id (for pre-existing)
# When create_compartment=true, existing_compartment_id is ignored.
# ==============================================================================
create_compartment      = true
compartment_name        = "test-network-compartment"
compartment_description = "Test compartment for network resources"
parent_compartment_id   = ""
existing_compartment_id = "ocid1.compartment.oc1..your-compartment-ocid"

# ==============================================================================
# VCN Configuration
# ==============================================================================
vcn_display_name = "test-vcn"
vcn_dns_label    = "testvcn"
vcn_cidr_blocks  = ["10.247.0.0/26"]
is_ipv6enabled   = false

# Delete protection - set to true in production to prevent accidental terraform destroy
enable_delete_protection = false

# DHCP Options - DNS configuration for instances in the VCN
# VcnLocalPlusInternet: Uses VCN internal DNS + internet DNS (recommended)
# VcnLocal: Only VCN internal DNS (no internet name resolution)
# CustomDnsServer: Use your own DNS servers
dhcp_options_display_name = "test-dhcp-options"
dns_server_type           = "VcnLocalPlusInternet"

# ==============================================================================
# Subnet CIDRs - Define once, referenced by name in NSG rules below
# Available names for NSG sources/destinations:
#   "anywhere"           → 0.0.0.0/0
#   "vcn"                → VCN CIDR (10.247.0.0/26)
#   "public-subnet"      → 10.247.0.0/28
#   "private-app-subnet" → 10.247.0.16/28
#   "private-db-subnet"  → 10.247.0.32/28
# ==============================================================================
public_subnet_cidr      = "10.247.0.0/28"  # 10.247.0.0 - 10.247.0.15
private_app_subnet_cidr = "10.247.0.16/28" # 10.247.0.16 - 10.247.0.31
private_db_subnet_cidr  = "10.247.0.32/28" # 10.247.0.32 - 10.247.0.47

# ==============================================================================
# Gateway Configuration
# ==============================================================================
create_internet_gateway       = true
internet_gateway_display_name = "test-internet-gateway"

create_nat_gateway       = true
nat_gateway_display_name = "test-nat-gateway"

create_service_gateway       = true
service_gateway_display_name = "test-service-gateway"

# ==============================================================================
# Route Tables Configuration
# ==============================================================================
route_tables = {
  "public" = {
    display_name = "public-route-table"
    route_rules = [
      {
        description         = "Route to Internet"
        destination         = "0.0.0.0/0"
        destination_type    = "CIDR_BLOCK"
        network_entity_type = "internet_gateway"
      }
    ]
  }
  "private" = {
    display_name = "private-route-table"
    route_rules = [
      {
        description         = "Route to NAT Gateway for internet access"
        destination         = "0.0.0.0/0"
        destination_type    = "CIDR_BLOCK"
        network_entity_type = "nat_gateway"
      },
      {
        # SERVICE_CIDR_BLOCK routes traffic to OCI services (Object Storage, etc.)
        # via the Service Gateway instead of going through the internet.
        # "all-iad-services-in-oracle-services-network" = All OCI services in the Ashburn (IAD) region
        # For other regions, use the appropriate service name (e.g., all-phx-services-in-oracle-services-network for Phoenix)
        description         = "Route to OCI Services"
        destination         = "all-iad-services-in-oracle-services-network"
        destination_type    = "SERVICE_CIDR_BLOCK"
        network_entity_type = "service_gateway"
      }
    ]
  }
}


# ==============================================================================
# NSG (Network Security Group) Configuration
# 
# SOURCES/DESTINATIONS: Use friendly names that get resolved automatically:
#   "anywhere"           → 0.0.0.0/0
#   "vcn"                → VCN CIDR
#   "public-subnet"      → Public subnet CIDR
#   "private-app-subnet" → Private app subnet CIDR
#   "private-db-subnet"  → Private DB subnet CIDR
#   Or use raw CIDR      → "192.168.1.0/24" (used as-is)
#
# PROTOCOLS: 6=TCP, 17=UDP, 1=ICMP, "all"=all protocols
# ==============================================================================
nsgs = {
  "web-nsg" = {
    display_name = "web-nsg"
    ingress_rules = {
      "allow-http" = {
        protocol    = "6"
        source      = "anywhere" # ← Friendly name!
        source_type = "CIDR_BLOCK"
        description = "Allow HTTP from anywhere"
        tcp_options = {
          destination_port_range = { min = 80, max = 80 }
        }
      }
      "allow-https" = {
        protocol    = "6"
        source      = "anywhere"
        source_type = "CIDR_BLOCK"
        description = "Allow HTTPS from anywhere"
        tcp_options = {
          destination_port_range = { min = 443, max = 443 }
        }
      }
      "allow-ssh" = {
        protocol    = "6"
        source      = "vcn" # ← Friendly name!
        source_type = "CIDR_BLOCK"
        description = "Allow SSH from VCN"
        tcp_options = {
          destination_port_range = { min = 22, max = 22 }
        }
      }
    }
    egress_rules = {
      "allow-all-egress" = {
        protocol         = "all"
        destination      = "anywhere"
        destination_type = "CIDR_BLOCK"
        description      = "Allow all outbound traffic"
      }
    }
  }

  "app-nsg" = {
    display_name = "app-nsg"
    ingress_rules = {
      "allow-from-web" = {
        protocol    = "6"
        source      = "public-subnet" # ← Friendly name!
        source_type = "CIDR_BLOCK"
        description = "Allow traffic from web subnet"
        tcp_options = {
          destination_port_range = { min = 8080, max = 8080 }
        }
      }
      "allow-ssh" = {
        protocol    = "6"
        source      = "vcn"
        source_type = "CIDR_BLOCK"
        description = "Allow SSH from VCN"
        tcp_options = {
          destination_port_range = { min = 22, max = 22 }
        }
      }
    }
    egress_rules = {
      "allow-all-egress" = {
        protocol         = "all"
        destination      = "anywhere"
        destination_type = "CIDR_BLOCK"
        description      = "Allow all outbound traffic"
      }
    }
  }

  "db-nsg" = {
    display_name = "db-nsg"
    ingress_rules = {
      "allow-from-app" = {
        protocol    = "6"
        source      = "private-app-subnet" # ← Friendly name!
        source_type = "CIDR_BLOCK"
        description = "Allow traffic from app subnet"
        tcp_options = {
          destination_port_range = { min = 1521, max = 1521 }
        }
      }
    }
    egress_rules = {
      "allow-all-egress" = {
        protocol         = "all"
        destination      = "anywhere"
        destination_type = "CIDR_BLOCK"
        description      = "Allow all outbound traffic"
      }
    }
  }
}

# ==============================================================================
# Common Tags (applied to all resources)
# ==============================================================================
freeform_tags = {
  "Environment" = "test"
  "Project"     = "poc-oci-network"
  "ManagedBy"   = "terraform"
}

# Defined tags require pre-created Tag Namespace in OCI Console (Identity → Tag Namespaces).
# Unlike freeform_tags, defined_tags enforce allowed values for governance & cost tracking.
# Format: "Namespace.TagKey" = "Value"
# Example: "Operations.CostCenter" = "CC-1234"
defined_tags = {}

