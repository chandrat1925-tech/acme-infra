variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "gateway_name" {
  type = string
}

variable "public_ip_name" {
  type = string
}

variable "gateway_subnet_id" {
  type = string
}

variable "sku" {
  type    = string
  default = "VpnGw1"
}

variable "vpn_client_address_space" {
  type    = list(string)
  default = ["172.16.0.0/24"]
}

variable "local_gateway_name" {
  type = string
}

variable "connection_name" {
  type = string
}

variable "onprem_gateway_address" {
  type = string
}

variable "onprem_address_space" {
  type = list(string)
}

variable "shared_key" {
  type      = string
  sensitive = true
}

variable "tags" {
  type = map(string)
  default = {}
}
