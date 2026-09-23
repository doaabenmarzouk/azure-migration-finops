resource "azurerm_resource_group" "migration" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "network" {
  name                = "vnet-migration-finops-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.migration.name
  address_space       = ["10.0.0.0/16"]

  tags = {
    environment = "dev"
    project     = "azure-migration-finops"
    managed_by  = "terraform"
  }
}

resource "azurerm_subnet" "subnet" {
  name                 = "subnet-migration-finops-dev"
  virtual_network_name = azurerm_virtual_network.network.name
  resource_group_name  = azurerm_resource_group.migration.name
  address_prefixes     = ["10.0.1.0/24"]
}