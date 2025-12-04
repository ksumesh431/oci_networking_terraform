# OCI Network Infrastructure POC

## 🚀 Overview

This repository contains **enterprise-grade Terraform code** for deploying a secure, modular, and scalable network infrastructure on Oracle Cloud Infrastructure (OCI). It is designed as a Proof of Concept (POC) for an OCI Landing Zone network layer, adhering to industry best practices and CIS benchmarks.

## 📂 Repository Structure

The project follows a modular architecture to ensure reusability and maintainability.

```text
poc-oci-network/
├── modules/                 # Reusable Terraform modules
│   ├── compartment/         # Compartment management
│   ├── vcn/                 # Virtual Cloud Network (VCN)
│   ├── subnet/              # Subnet management
│   ├── nsg/                 # Network Security Groups (NSGs)
│   ├── routing/             # Gateways & Route Tables
│   └── dhcp-options/        # DNS & DHCP configurations
│
└── envs/                    # Environment-specific configurations
    └── test/                # Test environment
        ├── main.tf          # Entry point (calls modules)
        ├── variables.tf     # Variable declarations
        ├── outputs.tf       # Output definitions
        ├── providers.tf     # Provider & Backend config
        ├── locals.tf        # Computed logic & helpers
        └── terraform.tfvars # ⭐️ SINGLE SOURCE OF TRUTH
```

## ⚙️ Configuration: Single Source of Truth

The design philosophy of this project centers around **simplicity for the operator**.

**`envs/<env>/terraform.tfvars`** is the **ONLY** file you need to modify to configure the infrastructure.

Instead of hunting through multiple files, you define high-level parameters here, and the underlying logic (in `locals.tf` and modules) handles the complexity.

### Key Configuration Areas:
- **CIDR Blocks**: Define VCN and Subnet CIDRs once; they automatically propagate to NSG rules.
- **Toggles**: Enable/disable features like IPv6, Gateways, or Compartment creation with simple booleans.
- **Tagging**: Define `freeform_tags` once to apply them to **all** resources automatically.

## 🏗️ Architecture & Features

- **3-Tier Network Topology**: Public (Web), Private (App), and Private (DB) subnets.
- **Security First**:
  - Uses **Network Security Groups (NSGs)** instead of Security Lists for granular control.
  - **Restricted Egress**: Traffic is locked down by default.
  - **Lifecycle Protection**: Critical resources (like VCNs) have delete protection options.
- **Connectivity**:
  - **Internet Gateway**: For public subnets.
  - **NAT Gateway**: For private subnets to access the internet securely.
  - **Service Gateway**: For private access to OCI services (Object Storage, etc.) without traversing the public internet.

## 🚀 Getting Started

1.  **Prerequisites**:
    - Terraform v1.0+
    - OCI API Key & Config configured locally (`~/.oci/config`)

2.  **Navigate to Environment**:
    ```bash
    cd envs/test
    ```

3.  **Configure**:
    Edit `terraform.tfvars` with your Tenancy OCID, User OCID, and desired network settings.

4.  **Deploy**:
    ```bash
    terraform init
    terraform plan
    terraform apply
    ```

## 🛡️ Best Practices Implemented

- **Modular Design**: Components are decoupled for independent lifecycle management.
- **Computed Locals**: Complex logic is abstracted away from the user input.
- **Remote State Ready**: Backend configuration is pre-staged in `providers.tf` (commented out for POC).
- **Code Formatting**: All code is formatted using `terraform fmt` for consistency.
