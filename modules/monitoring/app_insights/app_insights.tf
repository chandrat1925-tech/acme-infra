resource "azurerm_application_insights" "example" {
  name                = var.app_insight_name
  location            = var.rg_location
  resource_group_name = var.rg_name
  application_type    = var.application_type
  tags                = var.tags
}
