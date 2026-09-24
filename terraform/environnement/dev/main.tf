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
  location                 = var.location
  vnet_name                 = var.vnet_name
  vnet_address_space        = var.vnet_address_space
  subnet_name                = var.subnet_name
  subnet_address_prefixes   = var.subnet_address_prefixes
  nsg_name                    = var.nsg_name  
  tags                         = local.common_tags
}