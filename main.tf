resource "azurerm_network_security_group" "nsg" {

  for_each = var.network_security_groups

  name                =  "${var.environment}-nsg-${each.value.name}"
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = data.azurerm_resource_group.rg[each.key].location

  tags = each.value.tags

  dynamic "security_rule" {
    for_each = each.value.security_rules

    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = security_rule.value.direction
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol

      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range

      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix

      source_port_ranges          = security_rule.value.source_port_ranges
      destination_port_ranges     = security_rule.value.destination_port_ranges

      source_address_prefixes     = security_rule.value.source_address_prefixes
      destination_address_prefixes = security_rule.value.destination_address_prefixes

      description = security_rule.value.description
    }
  }

  timeouts {
    create = each.value.timeouts.create
    read   = each.value.timeouts.read
    update = each.value.timeouts.update
    delete = each.value.timeouts.delete
  }
}
