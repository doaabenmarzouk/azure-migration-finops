output "resource_group_name" {
  value = azurerm_resource_group.migration.name
}

output "virtual_network_name" {
  value = module.network.vnet_name
}

output "subnet_name" {
  value = module.network.subnet_name
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "vnet_address_space" {
  value = azurerm_virtual_network.network.address_space
}