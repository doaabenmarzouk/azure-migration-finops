variable "acr_name" {
  description = "Nom globalement unique du registre ACR"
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

variable "sku" {
  description = "SKU du registre ACR"
  type        = string
  default     = "Basic"

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.sku)
    error_message = "Le SKU doit être Basic, Standard ou Premium."
  }
}

variable "tags" {
  description = "Tags appliqués à l'ACR"
  type        = map(string)
  default     = {}
}