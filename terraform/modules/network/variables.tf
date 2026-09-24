variable "resource_group_name" {
  description = "Nom du Resource Group où créer les ressources réseau"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "vnet_name" {
  description = "Nom du réseau virtuel (VNet)"
  type        = string
}

variable "vnet_address_space" {
  description = "Plage d'adresses du VNet"
  type        = list(string)
}

variable "subnet_name" {
  description = "Nom du sous-réseau"
  type        = string
}

variable "subnet_address_prefixes" {
  description = "Plage d'adresses du sous-réseau"
  type        = list(string)
}

variable "tags" {
  description = "Tags à appliquer aux ressources réseau"
  type        = map(string)
  default     = {}
}
variable "nsg_name" {
    description = "Nom du Network Security Group"
    type        =  string 
}