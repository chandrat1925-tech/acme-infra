output "resource_group_name" {
  value = module.resource_group.name
}

output "vnet_id" {
  value = module.vnet.id
}

output "frontend_app_url" {
  value = module.frontend_app.default_hostname
}

output "middleware_app_url" {
  value = module.middleware_app.default_hostname
}

output "sql_server_fqdn" {
  value = module.sql.sql_server_fqdn
}
