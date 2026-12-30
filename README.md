# Azure Private DNS Zone Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-Infrastructure-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Azure-Private%20DNS-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Module-Reusable-success" />
</p>

## Overview

This Terraform module provisions and manages Azure Private DNS Zones and Virtual Network Links.

It supports multiple Private DNS Zones using `for_each`, allowing users to manage multiple DNS Zones and associate them with different Virtual Networks through a single reusable module.

## Features

- Create multiple Azure Private DNS Zones.
- Supports `for_each` for multiple DNS Zones.
- Associate Private DNS Zones with existing Virtual Networks.
- Uses Terraform Data Blocks for existing Resource Groups and Virtual Networks.
- Supports automatic DNS registration configuration.
- Supports custom resource tags.
- Configurable resource timeouts.
- Reusable across Dev, QA, Stage and Production environments.

## Repository Structure

```text
Azure-Private-DNS-Zone-Terraform-Module/
│
├── main.tf
├── variable.tf
├── output.tf
└── README.md
```

## Prerequisites

- Terraform >= 1.5
- AzureRM Provider
- Azure Subscription
- Existing Azure Resource Groups
- Existing Azure Virtual Networks
- Appropriate Azure RBAC permissions

## Module Usage

```hcl
module "private_dns_zone" {

  source = "git::https://github.com/SukhjiwanSinghAulakh/Azure-Private-DNS-Zone-Terraform-Module.git"

  environment       = var.environment
  private_dns_zones = var.private_dns_zones

}
```

## Input Variables

| Variable | Description | Type | Required |
|---|---|---|---|
| environment | Deployment environment | string | Yes |
| private_dns_zones | Private DNS Zone configuration | map(object) | Yes |
| name | Private DNS Zone name | string | Yes |
| resource_group_name | DNS Zone Resource Group | string | Yes |
| virtual_network_name | Existing Virtual Network name | string | Yes |
| vnet_resource_group_name | Virtual Network Resource Group | string | Yes |
| registration_enabled | Enable automatic DNS registration | bool | No |
| tags | Resource tags | map(string) | No |
| timeouts | Resource operation timeouts | object | No |

## Environment Configuration

### Dev Environment

```hcl
environment = "dev"

private_dns_zones = {

  app_service_dns = {
    name                     = "app.service.com"
    resource_group_name      = "dev-rg-india"
    virtual_network_name     = "dev-vnet-app_service"
    vnet_resource_group_name = "dev-rg-india"

    registration_enabled = false

    tags = {
      Environment = "Dev"
      ManagedBy   = "Terraform"
    }
  }

  mono_dns = {
    name                     = "mono.net"
    resource_group_name      = "dev-rg-india"
    virtual_network_name     = "dev-vnet-mono"
    vnet_resource_group_name = "dev-rg-india"

    registration_enabled = false

    tags = {
      Environment = "Dev"
      ManagedBy   = "Terraform"
    }
  }

  micro_dns = {
    name                     = "micro.com"
    resource_group_name      = "dev-rg-india"
    virtual_network_name     = "dev-vnet-micro"
    vnet_resource_group_name = "dev-rg-india"

    registration_enabled = false
  }
}
```

## Outputs

| Output | Description |
|---|---|
| private_dns_zone_ids | Map of Private DNS Zone IDs |
| private_dns_zone_names | Map of Private DNS Zone names |
| private_dns_vnet_link_ids | Map of Virtual Network Link IDs |

## Deployment

Initialize Terraform:

```bash
terraform init
```

Format Terraform files:

```bash
terraform fmt -recursive
```

Validate Terraform configuration:

```bash
terraform validate
```

Review deployment plan:

```bash
terraform plan
```

Deploy infrastructure:

```bash
terraform apply
```

## Architecture

```text
                 Azure Resource Group
                     dev-rg-india
                          |
          +---------------+---------------+
          |               |               |
     Private DNS      Private DNS     Private DNS
        Zone              Zone            Zone
     app.service.com    mono.net       micro.com
          |               |               |
     VNet Link        VNet Link       VNet Link
          |               |               |
   dev-vnet-app_service dev-vnet-mono dev-vnet-micro
```

## Important Notes

- Resource Groups and Virtual Networks must already exist.
- Each Private DNS Zone is linked to its configured Virtual Network.
- Automatic DNS registration is disabled by default.
- Private DNS Zone creation does not automatically create Private Endpoint A records.
- Use Azure Private DNS Zone Groups for automatic Private Endpoint DNS record management.
- Ensure appropriate permissions are assigned to the Terraform identity.

## Author

**Sukhjiwan Singh**

GitHub: https://github.com/SukhjiwanSinghAulakh

LinkedIn: https://linkedin.com/in/sukhjiwansingh

## License

This project is available for reuse and modification.ule
