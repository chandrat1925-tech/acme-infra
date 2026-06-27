data "azurerm_client_config" "current" {}

locals {
  common_tags = merge(var.tags, {
    environment = "dev"
    workload    = "acme-api"
    managed_by  = "terraform"
  })
}

module "resource_group" {
  source = "../modules/resource_group"

  rg_name     = var.resource_group_name
  rg_location = var.location
  tags        = local.common_tags
}

module "hub_vnet" {
  source = "../modules/network/vnet"

  vnet_name      = var.hub_vnet_name
  vnet_location  = var.location
  rg_name        = module.resource_group.name
  vnet_add_space = var.hub_vnet_address_space
  tags           = local.common_tags
}

module "spoke_vnet" {
  source = "../modules/network/vnet"

  vnet_name      = var.spoke_vnet_name
  vnet_location  = var.location
  rg_name        = module.resource_group.name
  vnet_add_space = var.spoke_vnet_address_space
  tags           = local.common_tags
}

module "hub_gateway_subnet" {
  source = "../modules/network/subnet"

  vnet_name         = module.hub_vnet.name
  subnet_name       = var.vpn_gateway_subnet_name
  rg_name           = module.resource_group.name
  subnet_add_prefix = var.vpn_gateway_subnet_prefix
}

module "frontend_subnet" {
  source = "../modules/network/subnet"

  vnet_name         = module.spoke_vnet.name
  subnet_name       = var.frontend_subnet_name
  rg_name           = module.resource_group.name
  subnet_add_prefix = var.frontend_subnet_prefix
  network_security_group_id = module.frontend_nsg.id
}

module "frontend_nsg" {
  source = "../modules/network/nsg"

  name                = "nsg-${var.frontend_subnet_name}"
  location            = var.location
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "middleware_subnet" {
  source = "../modules/network/subnet"

  vnet_name         = module.spoke_vnet.name
  subnet_name       = var.middleware_subnet_name
  rg_name           = module.resource_group.name
  subnet_add_prefix = var.middleware_subnet_prefix
  network_security_group_id = module.middleware_nsg.id
}

module "middleware_nsg" {
  source = "../modules/network/nsg"

  name                = "nsg-${var.middleware_subnet_name}"
  location            = var.location
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "gateway_subnet" {
  source = "../modules/network/subnet"

  vnet_name         = module.spoke_vnet.name
  subnet_name       = var.gateway_subnet_name
  rg_name           = module.resource_group.name
  subnet_add_prefix = var.gateway_subnet_prefix
  network_security_group_id = module.gateway_nsg.id
}

module "vpn_gateway" {
  source = "../modules/network/vpn_gateway"

  resource_group_name    = module.resource_group.name
  location               = var.location
  gateway_name           = var.vpn_gateway_name
  public_ip_name         = var.vpn_gateway_public_ip_name
  gateway_subnet_id      = module.hub_gateway_subnet.id
  sku                    = var.vpn_gateway_sku
  local_gateway_name     = "lgw-onprem-acme"
  connection_name        = var.vpn_connection_name
  onprem_gateway_address = var.onprem_gateway_address
  onprem_address_space   = var.onprem_address_space
  shared_key             = var.vpn_shared_key
  tags                   = local.common_tags

  depends_on = [module.hub_gateway_subnet]
}

module "gateway_nsg" {
  source = "../modules/network/nsg"

  name                = "nsg-${var.gateway_subnet_name}"
  location            = var.location
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "data_subnet" {
  source = "../modules/network/subnet"

  vnet_name         = module.spoke_vnet.name
  subnet_name       = var.data_subnet_name
  rg_name           = module.resource_group.name
  subnet_add_prefix = var.data_subnet_prefix
  network_security_group_id = module.data_nsg.id
}

module "data_nsg" {
  source = "../modules/network/nsg"

  name                = "nsg-${var.data_subnet_name}"
  location            = var.location
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "private_dns_webapp" {
  source = "../modules/network/private_dns_zone"

  name                = "privatelink.azurewebsites.net"
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "private_dns_sql" {
  source = "../modules/network/private_dns_zone"

  name                = "privatelink.database.windows.net"
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "private_dns_webapp_link" {
  source = "../modules/network/private_dns_zone_vnet_link"

  name                  = "${var.spoke_vnet_name}-webapp-link"
  resource_group_name   = module.resource_group.name
  private_dns_zone_name = module.private_dns_webapp.name
  virtual_network_id    = module.spoke_vnet.id
  tags                  = local.common_tags
}

module "private_dns_sql_link" {
  source = "../modules/network/private_dns_zone_vnet_link"

  name                  = "${var.spoke_vnet_name}-sql-link"
  resource_group_name   = module.resource_group.name
  private_dns_zone_name = module.private_dns_sql.name
  virtual_network_id    = module.spoke_vnet.id
  tags                  = local.common_tags
}

module "hub_to_spoke_peering" {
  source = "../modules/network/vnet_peering"

  resource_group_name = module.resource_group.name
  vnet_name           = module.hub_vnet.name
  remote_vnet_id      = module.spoke_vnet.id
  peering_name        = "hub-to-spoke"
}

module "spoke_to_hub_peering" {
  source = "../modules/network/vnet_peering"

  resource_group_name = module.resource_group.name
  vnet_name           = module.spoke_vnet.name
  remote_vnet_id      = module.hub_vnet.id
  peering_name        = "spoke-to-hub"
}

module "frontend_app" {
  source = "../modules/appservice"

  app_service_plan_name         = var.frontend_app_service_plan_name
  location                       = var.location
  rg_name                        = module.resource_group.name
  sku_size                       = var.app_service_sku_name
  sku_tier                       = var.app_service_sku_tier
  app_service_name               = var.frontend_app_service_name
  public_network_access_enabled = false
  virtual_network_subnet_id      = module.frontend_subnet.id
}

module "middleware_app" {
  source = "../modules/appservice"

  app_service_plan_name         = var.middleware_app_service_plan_name
  location                       = var.location
  rg_name                        = module.resource_group.name
  sku_size                       = var.app_service_sku_name
  sku_tier                       = var.app_service_sku_tier
  app_service_name               = var.middleware_app_service_name
  public_network_access_enabled = false
  virtual_network_subnet_id      = module.middleware_subnet.id
}

module "private_endpoint_middleware" {
  source = "../modules/network/private_endpoint"

  name                    = "${var.middleware_app_service_name}-pe"
  location                = var.location
  resource_group_name     = module.resource_group.name
  subnet_id               = module.middleware_subnet.id
  target_resource_id      = module.middleware_app.id
  subresource_names       = ["sites"]
  private_connection_name = "${var.middleware_app_service_name}-psc"
  private_dns_zone_ids    = [module.private_dns_webapp.id]
  tags                    = local.common_tags

  depends_on = [module.middleware_app, module.middleware_subnet, module.private_dns_webapp]
}

module "application_gateway" {
  source = "../modules/network/application_gateway"

  vnet_name                      = module.spoke_vnet.name
  rg_name                        = module.resource_group.name
  frontend_subnet_name           = var.gateway_subnet_name
  front_end_address_prefixes     = var.gateway_subnet_prefix
  backend_subnet_name            = var.frontend_subnet_name
  back_end_address_prefixes      = var.frontend_subnet_prefix
  public_ip_name                 = "pip-acme-agw"
  public_ip_location             = var.location
  public_ip_allocation_method    = "Static"
  app_gateway_name               = "agw-acme-frontend"
  app_gateway_location           = var.location
  sku_name                       = "Standard_v2"
  sku_tier                       = "Standard_v2"
  sku_capacity                   = 1
  gateway_ip_config_name         = "agw-ip-config"
  backend_http_settings_cookie_based_affinity = "Disabled"
  backend_http_settings_path     = "/"
  backend_http_settings_port     = 80
  backend_http_settings_protocol = "Http"
  backend_http_settings_request_timeout = 30
  http_listener_protocol         = "Http"
  request_routing_rule_type      = "Basic"
  subnet_id                      = module.gateway_subnet.id
  tags                           = local.common_tags
}

module "key_vault" {
  source = "../modules/keyvault"

  rg_name                    = module.resource_group.name
  key_vault_name             = var.key_vault_name
  rg_location                = var.location
  enabled_for_disk_encryption = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
  sku_name                   = "standard"
  key_permissions            = "Get, List, WrapKey, UnwrapKey, Create"
  secret_permissions         = "Get"
  storage_permissions        = "Get"
  tags                       = local.common_tags
}

module "sql" {
  source = "../modules/sql"

  rg_name                    = module.resource_group.name
  rg_location                = var.location
  ms_sql_server_name         = var.sql_server_name
  ms_sql_server_version      = "12.0"
  admin_user_name            = var.sql_admin_username
  admin_password             = var.sql_admin_password
  ms_sql_db_name             = var.sql_database_name
  tags                       = local.common_tags
  storage_account_name       = ""
  storage_account_tier       = ""
  storage-account_replication_type = ""
}

module "private_endpoint_sql" {
  source = "../modules/network/private_endpoint"

  name                    = "${var.sql_server_name}-pe"
  location                = var.location
  resource_group_name     = module.resource_group.name
  subnet_id               = module.data_subnet.id
  target_resource_id      = module.sql.sql_server_id
  subresource_names       = ["sqlServer"]
  private_connection_name = "${var.sql_server_name}-psc"
  private_dns_zone_ids    = [module.private_dns_sql.id]
  tags                    = local.common_tags

  depends_on = [module.sql, module.middleware_subnet, module.private_dns_sql]
}

module "app_insights" {
  source = "../modules/monitoring/app_insights"

  rg_name         = module.resource_group.name
  app_insight_name = var.app_insights_name
  rg_location     = var.location
  application_type = "web"
  tags            = local.common_tags
}

module "log_analytics" {
  source = "../modules/monitoring/log_analytics_workspace"

  rg_name                     = module.resource_group.name
  log_analytics_workspace_name = var.log_analytics_workspace_name
  log_analytics_location      = var.location
  sku                         = "PerGB2018"
  retention_time              = 30
  tags                        = local.common_tags
}
