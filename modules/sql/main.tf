resource "azurerm_mssql_server" "acme" {
  name                         = var.ms_sql_server_name
  resource_group_name          = var.rg_name
  location                     = var.rg_location
  version                      = var.ms_sql_server_version
  administrator_login          = var.admin_user_name
  administrator_login_password = var.admin_password
  minimum_tls_version          = "1.2"
  public_network_access_enabled = false
  tags                         = var.tags
}

resource "azurerm_mssql_database" "landing_zone" {
  name      = var.ms_sql_db_name
  server_id = azurerm_mssql_server.acme.id
  sku_name  = "Basic"
  tags      = var.tags
}