resource "azurerm_service_plan" "acme" {
  name                = var.app_service_plan_name
  location            = var.location
  resource_group_name = var.rg_name
  os_type             = "Linux"
  sku_name            = var.sku_size
}

resource "azurerm_linux_web_app" "acme" {
  name                          = var.app_service_name
  location                      = var.location
  resource_group_name           = var.rg_name
  service_plan_id               = azurerm_service_plan.acme.id
  https_only                    = true
  public_network_access_enabled = var.public_network_access_enabled
  virtual_network_subnet_id     = var.virtual_network_subnet_id

  site_config {
    always_on = true

    application_stack {
      dotnet_version = "8.0"
    }
  }
}