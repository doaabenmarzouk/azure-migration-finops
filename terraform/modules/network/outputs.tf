output "vnet_id" {
  description = "ID du réseau virtuel créé"
  value       = azurerm_virtual_network.network.id
}

output "vnet_name" {
  description = "Nom du réseau virtuel créé"
  value       = azurerm_virtual_network.network.name
}

output "subnet_id" {
  description = "ID du sous-réseau créé (nécessaire pour AKS plus tard)"
  value       = azurerm_subnet.subnet.id
}

output "subnet_name" {
  description = "Nom du sous-réseau créé"
  value       = azurerm_subnet.subnet.name
}
output "nsg_id"  {
    description = "ID du Network Security Group créé"
    value       =   azurerm_network_security_group.nsg.id
}
output "vnet_address_space" {
  description = "Plage d'adresses du réseau virtuel"
  value       = azurerm_virtual_network.network.address_space
}