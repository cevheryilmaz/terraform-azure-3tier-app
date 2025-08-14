variable "project_name" {
  type = string
}

variable "location" {
  type    = string
  default = "westeurope"
}

variable "resource_group_name" {
  type = string
}

variable "address_space" {
  type    = list(string)
  default = ["10.30.0.0/16"]
}

variable "web_subnet_cidr" {
  type    = string
  default = "10.30.1.0/24"
}

variable "app_subnet_cidr" {
  type    = string
  default = "10.30.2.0/24"
}

variable "db_subnet_cidr" {
  type    = string
  default = "10.30.3.0/24"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "ssh_public_key" {
  type = string
}

variable "db_admin_user" {
  type    = string
  default = "pgadmin"
}

variable "db_admin_password" {
  type      = string
  sensitive = true
}
