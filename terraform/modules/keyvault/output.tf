output "key_vault_id" {
  description = "ID du Key Vault créé"
  value       = azurerm_key_vault.ks.id
}

output "key_vault_uri" {
  description = "URI du Key Vault"
  value       = azurerm_key_vault.ks.vault_uri
}

output "key_vault_name" {
  description = "Nom du Key Vault"
  value       = azurerm_key_vault.ks.name
}