output "sql_server_id" {
  value = azurerm_mssql_server.acme.id
}

output "sql_server_fqdn" {
  value = azurerm_mssql_server.acme.fully_qualified_domain_name
}
