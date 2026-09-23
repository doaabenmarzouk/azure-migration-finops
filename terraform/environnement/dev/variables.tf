variable "subscription_id" {
  type      = string
  sensitive = true
}

variable "resource_group_name" {
  type    = string
  default = "rg-migration-finops-dev"
}

variable "location" {
  type    = string
  default = "westeurope"
}