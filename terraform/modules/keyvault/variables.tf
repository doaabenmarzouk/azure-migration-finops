variable "key_vault_name" {
  description = "Nom globalement unique du Key Vault"
  type        = string
}

variable "resource_group_name" {
  description = "Nom du groupe de ressources"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "tags" {
  description = "Tags appliqués au Key Vault"
  type        = map(string)
  default     = {}
}