output "nsg_ids" {
  description = "Network Security Group IDs"

  value = {
    for key, nsg in azurerm_network_security_group.nsg :
    key => nsg.id
  }
}

output "nsg_names" {
  value = {
    for key, nsg in azurerm_network_security_group.nsg :
    key => nsg.name
  }
}
