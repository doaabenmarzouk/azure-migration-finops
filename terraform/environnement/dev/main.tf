locals {
  common_tags = {
    environment = var.environment
    project     = "azure-migration-finops"
    managed_by  = "terraform"
  }
}

resource "azurerm_resource_group" "migration" {
  name     = var.resource_group_name
  location = var.location

  tags = local.common_tags
}

resource "azurerm_virtual_network" "network" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = azurerm_resource_group.migration.name
  address_space       = var.vnet_address_space

  tags = local.common_tags
}

resource "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  virtual_network_name = azurerm_virtual_network.network.name
  resource_group_name  = azurerm_resource_group.migration.name
  address_prefixes     = var.subnet_address_prefixes
}