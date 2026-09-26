variable "resource_group_name" {
  description = "Nom du groupe de ressources Azure qui contient AKS"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "aks_name" {
  description = "Nom du cluster AKS"
  type        = string
}

variable "dns_prefix" {
  description = "Préfixe DNS du cluster AKS"
  type        = string
}

variable "kubernetes_version" {
  description = "Version Kubernetes du cluster AKS. Null = version par défaut Azure."
  type        = string
  default     = null
}

variable "sku_tier" {
  description = "Niveau de service AKS"
  type        = string
  default     = "Free"

  validation {
    condition     = contains(["Free", "Standard", "Premium"], var.sku_tier)
    error_message = "sku_tier doit être Free, Standard ou Premium."
  }
}

variable "subnet_id" {
  description = "ID du subnet où déployer les nœuds AKS"
  type        = string
}

variable "node_count" {
  description = "Nombre initial de nœuds dans le pool système"
  type        = number
  default     = 1

  validation {
    condition     = var.node_count >= 1
    error_message = "node_count doit être supérieur ou égal à 1."
  }
}

variable "vm_size" {
  description = "Taille des machines virtuelles du pool système"
  type        = string
  default     = "Standard_DS2_v2"

  validation {
    condition     = length(trimspace(var.vm_size)) > 0
    error_message = "vm_size ne doit pas être vide."
  }
}

variable "enable_auto_scaling" {
  description = "Active ou désactive l'autoscaling du pool système"
  type        = bool
  default     = false
}

variable "min_count" {
  description = "Nombre minimum de nœuds lorsque l'autoscaling est activé"
  type        = number
  default     = 1

  validation {
    condition     = var.min_count >= 1
    error_message = "min_count doit être supérieur ou égal à 1."
  }
}

variable "max_count" {
  description = "Nombre maximum de nœuds lorsque l'autoscaling est activé"
  type        = number
  default     = 2

  validation {
    condition     = var.max_count >= 1
    error_message = "max_count doit être supérieur ou égal à 1."
  }
}

variable "tags" {
  description = "Tags appliqués aux ressources Azure"
  type        = map(string)
  default     = {}
}