terraform {
  backend "azurerm" {
    resource_group_name  = "<STATE_RG>"
    storage_account_name = "<STATE_STORAGE_ACCOUNT>"
    container_name       = "tfstate"
    key                  = "terraform-azure-3tier/prod.tfstate"
  }
}