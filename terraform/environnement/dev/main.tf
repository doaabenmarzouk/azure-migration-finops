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

module "network" {
  source = "../../modules/network"

  resource_group_name     = azurerm_resource_group.migration.name
  location                = var.location
  vnet_name               = var.vnet_name
  vnet_address_space      = var.vnet_address_space
  subnet_name             = var.subnet_name
  subnet_address_prefixes = var.subnet_address_prefixes
  nsg_name                = var.nsg_name
  tags                    = local.common_tags
}
moved {
  from = azurerm_virtual_network.network
  to   = module.network.azurerm_virtual_network.network
}

moved {
  from = azurerm_subnet.subnet
  to   = module.network.azurerm_subnet.subnet
}
module "acr" {
  source = "../../modules/acr"

  acr_name            = var.acr_name
  resource_group_name = azurerm_resource_group.migration.name
  location            = var.location
  sku                 = var.acr_sku
  tags                = local.common_tags
}
