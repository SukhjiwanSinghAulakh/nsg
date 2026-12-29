# Network Security Group (NSG) Module

<p align="center">
  <a href="https://github.com/">
    <img src="https://img.shields.io/badge/GitHub-View%20Repository-181717?logo=github&logoColor=white" alt="GitHub repository">
  </a>
  <img src="https://img.shields.io/badge/Terraform-%3E%3D1.5-7B42BC?logo=terraform&logoColor=white" alt="Terraform">
  <img src="https://img.shields.io/badge/Azure-AzureRM-0078D4?logo=microsoftazure&logoColor=white" alt="Azure">
</p>


Reusable Terraform module to create Azure Network Security Groups and configurable security rules.

## Inputs

| Name | Type | Required | Description |
|---|---|---:|---|
| `network_security_groups` | `map(object)` | Yes | Map of NSG configurations |
| `name` | `string` | Yes | NSG name |
| `resource_group_name` | `string` | Yes | Resource Group name |
| `location` | `string` | Yes | Azure region |
| `security_rules` | `map(object)` | No | Custom security rules |
| `tags` | `map(string)` | No | Resource tags |
| `timeouts` | `object` | No | Resource operation timeouts |

## Security rule inputs

| Name | Description |
|---|---|
| `name` | Rule name |
| `priority` | Priority from 100 to 4096; must be unique within the NSG |
| `direction` | `Inbound` or `Outbound` |
| `access` | `Allow` or `Deny` |
| `protocol` | `Tcp`, `Udp`, `Icmp`, or `*` |
| `source_address_prefix` | Source IP, CIDR, or service tag |
| `destination_address_prefix` | Destination IP, CIDR, or service tag |
| `destination_port_range` | Destination port or range |

## Example input

```hcl
network_security_groups = {{
  frontend = {{
    name                = "nsg-frontend"
    resource_group_name = "rg-dev"
    location            = "East US"

    security_rules = {{
      allow_https = {{
        name                       = "Allow-HTTPS"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_address_prefix      = "Internet"
        destination_address_prefix = "*"
        destination_port_range     = "443"
      }}
    }}
  }}
}}
```

## Root module call

```hcl
module "nsg" {{
  source                  = "../../modules/nsg" (or) source                  = "git::https://github.com/SukhjiwanSinghAulakh/nsg.git"
  network_security_groups = var.network_security_groups
}}
```

## Input explanation and security notes

- `priority` controls rule evaluation order; lower numbers have higher priority.
- `direction` selects inbound or outbound traffic.
- `source_address_prefix` restricts where traffic comes from.
- `destination_port_range` identifies the target port.
- Restrict production access to trusted IP ranges; avoid broad `*` inbound rules for sensitive ports.
- Ensure the module does not set both singular and plural port/address range arguments for the same rule.

## Run

```bash
terraform init (or) terraform init -upgrade
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```
