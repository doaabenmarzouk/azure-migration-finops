output "acr_id" {
  description = "ID du registre ACR"
  value       = azurerm_container_registry.acr.id
}

output "acr_name" {
  description = "Nom du registre ACR"
  value       = azurerm_container_registry.acr.name
}

output "login_server" {
  description = "Adresse du serveur de connexion ACR"
  value       = azurerm_container_registry.acr.login_server
}