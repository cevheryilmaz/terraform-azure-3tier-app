resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "network" {
  source              = "../../modules/network"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  vnet_name           = "${var.project_name}-vnet"
  address_space       = var.address_space

  subnets = {
    web = {
      address_prefix = var.web_subnet_cidr
      nsg_rules = [
        { name = "allow-http", priority = 100, direction = "Inbound", access = "Allow", protocol = "Tcp",
          source_port_range = "*", destination_port_range = "80", source_address_prefix = "*", destination_address_prefix = "*" },
        { name = "allow-ssh", priority = 110, direction = "Inbound", access = "Allow", protocol = "Tcp",
          source_port_range = "*", destination_port_range = "22", source_address_prefix = "*", destination_address_prefix = "*" }
      ]
    }
    app = {
      address_prefix = var.app_subnet_cidr
      nsg_rules = []
    }
    db = {
      address_prefix = var.db_subnet_cidr
      nsg_rules = []
    }
  }
}

module "web_vm" {
  source              = "../../modules/vm"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  name                = "${var.project_name}-web"
  subnet_id           = module.network.subnet_ids["web"]
  admin_username      = var.admin_username
  ssh_public_key      = var.ssh_public_key
  public_ip           = true
  vm_size             = "Standard_B2s"
}

module "db" {
  source              = "../../modules/database"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  name                = "${var.project_name}-pg"
  admin_user          = var.db_admin_user
  admin_password      = var.db_admin_password
  allowed_cidrs       = [var.web_subnet_cidr]
  sku_name = "B_Standard_B1ms"
  version  = "15"     
  }            