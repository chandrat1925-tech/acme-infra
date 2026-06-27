variable "rg_name"{}
variable "log_analytics_workspace_name"{}
variable "log_analytics_location"{}
variable "sku"{}
variable "retention_time"{}
variable "tags"{
    type = map(string)
}