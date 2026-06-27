variable "vnet_name"{}
variable "rg_name"{}
variable "frontend_subnet_name"{}
variable "front_end_address_prefixes"{
    type = list(string)
}
variable "backend_subnet_name"{}
variable "back_end_address_prefixes"{
    type = list(string)
}
variable "public_ip_name"{}
variable "public_ip_location"{}
variable "public_ip_allocation_method"{}
variable "app_gateway_name"{}
variable "app_gateway_location"{}
variable "sku_name"{}
variable "sku_tier"{}
variable "sku_capacity"{}
variable "gateway_ip_config_name"{}
variable "backend_http_settings_cookie_based_affinity"{}
variable "backend_http_settings_path"{}
variable "backend_http_settings_port"{}
variable "backend_http_settings_protocol"{}
variable "backend_http_settings_request_timeout"{}
variable "http_listener_protocol"{}
variable "request_routing_rule_type"{}
variable "subnet_id" {
  type    = string
  default = null
}

variable "tags"{
    type = map(string)
}