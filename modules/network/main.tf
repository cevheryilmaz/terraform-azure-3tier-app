terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.100.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
}

# Create NSG + Subnet per entry
locals {
  subnet_names = keys(var.subnets)
}

resource "azurerm_network_security_group" "nsg" {
  for_each            = var.subnets
  name                = "${each.key}-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name

  security_rule = [for r in each.value.nsg_rules : {
    name                       = r.name
    priority                   = r.priority
    direction                  = r.direction
    access                     = r.access
    protocol                   = r.protocol
    source_port_range          = r.source_port_range
    destination_port_range     = r.destination_port_range
    source_address_prefix      = r.source_address_prefix
    destination_address_prefix = r.destination_address_prefix
    description                = null
  }]
}

resource "azurerm_subnet" "subnet" {
  for_each             = var.subnets
  name                 = each.key
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [each.value.address_prefix]
}

resource "azurerm_subnet_network_security_group_association" "assoc" {
  for_each                  = var.subnets
  subnet_id                 = azurerm_subnet.subnet[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
}