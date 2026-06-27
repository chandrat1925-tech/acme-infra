variable "rg_name" {}
variable "key_vault_name" {}
variable "rg_location" {}
variable "enabled_for_disk_encryption" {}
variable "soft_delete_retention_days" {}
variable "purge_protection_enabled" {}
variable "sku_name" {}
variable "key_permissions" {}
variable "secret_permissions" {}
variable "storage_permissions" {}
variable "tags"{
    type = map(string)
}