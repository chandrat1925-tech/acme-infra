variable "app_service_plan_name" {}
variable "location" {}
variable "rg_name" {}
variable "sku_size" {}
variable "sku_tier" {}
variable "app_service_name" {}
variable "public_network_access_enabled" {
  type    = bool
  default = false
}
variable "virtual_network_subnet_id" {
  type    = string
  default = null
}