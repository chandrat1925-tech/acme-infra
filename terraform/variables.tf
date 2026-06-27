variable "resource_group_name" {
  type    = string
  default = "rg-acme-ecommerce"
}

variable "location" {
  type    = string
  default = "westeurope"
}

variable "tags" {
  type = map(string)
  default = {
    owner = "acme"
    project = "ecommerce-api"
  }
}

variable "hub_vnet_name" {
  type    = string
  default = "vnet-hub-acme"
}

variable "hub_vnet_address_space" {
  type    = list(string)
  default = ["10.10.0.0/16"]
}

variable "spoke_vnet_name" {
  type    = string
  default = "vnet-spoke-acme"
}

variable "spoke_vnet_address_space" {
  type    = list(string)
  default = ["10.20.0.0/16"]
}

variable "frontend_subnet_name" {
  type    = string
  default = "snet-frontend"
}

variable "frontend_subnet_prefix" {
  type    = list(string)
  default = ["10.20.1.0/24"]
}

variable "middleware_subnet_name" {
  type    = string
  default = "snet-middleware"
}

variable "middleware_subnet_prefix" {
  type    = list(string)
  default = ["10.20.2.0/24"]
}

variable "gateway_subnet_name" {
  type    = string
  default = "snet-agw"
}

variable "gateway_subnet_prefix" {
  type    = list(string)
  default = ["10.20.10.0/24"]
}

variable "data_subnet_name" {
  type    = string
  default = "snet-data"
}

variable "data_subnet_prefix" {
  type    = list(string)
  default = ["10.20.20.0/24"]
}

variable "frontend_app_service_plan_name" {
  type    = string
  default = "asp-acme-frontend"
}

variable "middleware_app_service_plan_name" {
  type    = string
  default = "asp-acme-middleware"
}

variable "frontend_app_service_name" {
  type    = string
  default = "app-acme-frontend"
}

variable "middleware_app_service_name" {
  type    = string
  default = "app-acme-middleware"
}

variable "app_service_sku_name" {
  type    = string
  default = "P1v3"
}

variable "app_service_sku_tier" {
  type    = string
  default = "PremiumV3"
}

variable "sql_server_name" {
  type    = string
  default = "sql-acme-ecommerce"
}

variable "sql_database_name" {
  type    = string
  default = "sqldb-acme-ecommerce"
}

variable "sql_database_sku_name" {
  type    = string
  default = "S0"
}

variable "sql_admin_username" {
  type    = string
  default = "sqladminuser"
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "key_vault_name" {
  type    = string
  default = "kvacmecommerce001"
}

variable "app_insights_name" {
  type    = string
  default = "appi-acme-ecommerce"
}

variable "log_analytics_workspace_name" {
  type    = string
  default = "law-acme-ecommerce"
}

variable "vpn_gateway_name" {
  type    = string
  default = "vgw-acme-hub"
}

variable "vpn_gateway_sku" {
  type    = string
  default = "VpnGw1"
}

variable "vpn_gateway_subnet_name" {
  type    = string
  default = "GatewaySubnet"
}

variable "vpn_gateway_subnet_prefix" {
  type    = list(string)
  default = ["10.10.10.0/27"]
}

variable "vpn_gateway_public_ip_name" {
  type    = string
  default = "pip-acme-vpn"
}

variable "vpn_connection_name" {
  type    = string
  default = "conn-onprem-acme"
}

variable "onprem_gateway_address" {
  type    = string
  default = "203.0.113.10"
}

variable "onprem_address_space" {
  type    = list(string)
  default = ["192.168.100.0/24"]
}

variable "vpn_shared_key" {
  type      = string
  sensitive = true
  default   = "ChangeMe123!"
}
