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

output "key_vault_id" {
  description = "ID du Key Vault créé"
  value       = module.keyvault.key_vault_id
}

output "key_vault_uri" {
  description = "URI du Key Vault"
  value       = module.keyvault.key_vault_uri
}

output "key_vault_name" {
  description = "Nom du Key Vault"
  value       = module.keyvault.key_vault_name
}

output "kubelet_identity_client_id" {
  description = "Client ID de l'identité kubelet (pour Key Vault CSI Driver)"
  value       = module.aks.kubelet_identity_client_id
}

output "aks_tenant_id" {
  description = "Tenant ID du cluster AKS"
  value       = module.aks.aks_tenant_id
}