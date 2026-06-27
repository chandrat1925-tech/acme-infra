resource "azurerm_resource_group" "acme" {
  name     = var.rg_name
  location = var.rg_location
  tags     = var.tags
}
