variable "subscription_id" {
  description = "ID de l'abonnement Azure"
  type        = string
  sensitive   = true
}

variable "resource_group_name" {
  description = "Nom du Resource Group Azure"
  type        = string
  default     = "rg-migration-finops-dev"
}

variable "location" {
  description = "Région Azure où créer les ressources"
  type        = string
  default     = "belgiumcentral"
}

variable "environment" {
  description = "Nom de l'environnement (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "vnet_name" {
  description = "Nom du réseau virtuel (VNet)"
  type        = string
  default     = "vnet-migration-finops-dev"
}

variable "vnet_address_space" {
  description = "Plage d'adresses du VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "Nom du sous-réseau"
  type        = string
  default     = "subnet-migration-finops-dev"
}

variable "subnet_address_prefixes" {
  description = "Plage d'adresses du sous-réseau"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}
variable "nsg_name" {
  description = "Nom du Network Security Group"
  type        = string
  default     = "nsg-migration-finops-dev"
}

variable "acr_name" {
  description = "Nom globalement unique de l'Azure Container Registry"
  type        = string
  default     = "acrmigrationfinopsdev01"
}

variable "acr_sku" {
  description = "SKU de l'Azure Container Registry"
  type        = string
  default     = "Basic"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.acr_sku)
    error_message = "Le SKU doit être Basic, Standard ou Premium."
  }
}

variable "aks_name" {
  description = "Nom du cluster AKS"
  type        = string
  default     = "aks-migration-finops-dev"
}

variable "aks_dns_prefix" {
  description = "Préfixe DNS du cluster AKS"
  type        = string
  default     = "aksmigrationfinopsdev"
}

variable "key_vault_name" {
  description = "Nom globalement unique du Key Vault"
  type        = string
  default     = "kv-migrationfinops-dev"
}

