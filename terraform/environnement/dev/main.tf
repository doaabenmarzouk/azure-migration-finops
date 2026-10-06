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
module "aks" {
  source = "../../modules/aks"

  aks_name             = var.aks_name          # ← celle-ci
  resource_group_name  = azurerm_resource_group.migration.name   # pas une variable, ignore
  location              = var.location            # ← déjà existante
  dns_prefix             = var.aks_dns_prefix    # ← celle-ci
  subnet_id               = module.network.subnet_id   # pas une variable, ignore
  node_count              = 1                       # valeur en dur, pas une variable
  vm_size                  = "Standard_DS2_v2"        # valeur en dur, pas une variable
  sku_tier                  = "Free"                # valeur en dur, pas une variable
  enable_auto_scaling     = false                 # valeur en dur, pas une variable
  tags                        = local.common_tags   # pas une variable
}
resource "azurerm_role_assignment" "aks_acr_pull"{
          scope                = module.acr.acr_id
          role_definition_name = "AcrPull"
          principal_id         = module.aks.kubelet_identity_object_id
}
data "azurerm_client_config" "current" {}
module "keyvault" {
  source = "../../modules/keyvault"

  key_vault_name       = var.key_vault_name
  resource_group_name  = azurerm_resource_group.migration.name
  location              = var.location
  tags                     = local.common_tags
}
resource "azurerm_role_assignment" "aks_keyvault_secrets_user" {
  scope                = module.keyvault.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id          = module.aks.aks_principal_id
}