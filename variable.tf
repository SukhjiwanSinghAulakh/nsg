variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "uat", "prod"], lower(var.environment))
    error_message = "Environment must be dev, uat, or prod."
  }
}

variable "network_security_groups" {
  description = "Map of Azure Network Security Groups"

  type = map(object({

    # Mandatory arguments
    name                = string
    resource_group_name = string
    location            = string

    # Optional arguments
    tags = optional(map(string), {})

    security_rules = optional(map(object({

      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string

      source_port_range          = optional(string, "*")
      destination_port_range     = optional(string, "*")

      source_address_prefix      = optional(string, "*")
      destination_address_prefix = optional(string, "*")

      source_port_ranges          = optional(list(string))
      destination_port_ranges     = optional(list(string))
      source_address_prefixes     = optional(list(string))
      destination_address_prefixes = optional(list(string))

      description = optional(string)

    })), {})

    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})

  }))
}
