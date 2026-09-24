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
  value = module.network.vnet_address_space
}

output "acr_name" {
  description = "Nom de l'Azure Container Registry"
  value       = module.acr.acr_name
}

output "acr_login_server" {
  description = "Serveur de connexion de l'Azure Container Registry"
  value       = module.acr.login_server
}

output "acr_id" {
  description = "ID de l'Azure Container Registry"
  value       = module.acr.acr_id
}