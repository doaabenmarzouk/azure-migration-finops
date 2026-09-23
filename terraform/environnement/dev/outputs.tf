output "resource_group_name" {
  value = azurerm_resource_group.migration.name
}

output "virtual_network_name" {
  value = azurerm_virtual_network.network.name
}

output "subnet_name" {
  value = azurerm_subnet.subnet.name
}

output "subnet_id" {
  value = azurerm_subnet.subnet.id
}

output "vnet_address_space" {
  value = azurerm_virtual_network.network.address_space
}