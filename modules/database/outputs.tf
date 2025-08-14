output "server_name" { value = azurerm_postgresql_flexible_server.this.name }
output "fqdn" { value = azurerm_postgresql_flexible_server.this.fqdn }
output "connection_string" {
  value = "postgresql://${azurerm_postgresql_flexible_server.this.administrator_login}:${var.admin_password}@${azurerm_postgresql_flexible_server.this.fqdn}:5432/appdb"
}