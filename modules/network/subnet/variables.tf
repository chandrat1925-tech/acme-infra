variable "vnet_name"{}
variable "subnet_name"{}
variable "rg_name"{}
variable "subnet_add_prefix"{
    type = list(string)
}

variable "network_security_group_id" {
  type    = string
  default = null
}
# variable "tags"{
#     type = map(string)
# }