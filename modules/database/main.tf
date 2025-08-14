terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.100.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.5.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "random_id" "suffix" {
  byte_length = 2
}

resource "azurerm_postgresql_flexible_server" "this" {
  name                   = "${var.name}-${random_id.suffix.hex}"
  resource_group_name    = var.resource_group_name
  location               = var.location
  sku_name               = var.sku_name
  version                = var.version
  storage_mb             = 32768
  backup_retention_days  = 7
  administrator_login    = var.admin_user
  administrator_password = var.admin_password
  zone                   = "1"
  public_network_access_enabled = true
}

resource "azurerm_postgresql_flexible_database" "db" {
  name      = "appdb"
  server_id = azurerm_postgresql_flexible_server.this.id
  charset   = "UTF8"
  collation = "en_US.UTF8"
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "azure" {
  name             = "allow-azure"
  server_id        = azurerm_postgresql_flexible_server.this.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "cidrs" {
  for_each         = toset(var.allowed_cidrs)
  name             = replace(each.value, "/", "-")
  server_id        = azurerm_postgresql_flexible_server.this.id
  start_ip_address = cidrhost(each.value, 0)
  end_ip_address   = cidrhost(each.value, cidrnetmask(each.value) == 32 ? 0 : 255)
}