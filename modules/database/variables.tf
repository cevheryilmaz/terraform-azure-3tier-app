variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "name" {
  type = string
}

variable "admin_user" {
  type = string
}

variable "admin_password" {
  type = string
}

variable "sku_name" {
  type    = string
  default = "B_Standard_B1ms"
}

variable "version" {
  type    = string
  default = "15"
}

variable "allowed_cidrs" {
  description = "List of client CIDRs allowed to access the DB"
  type        = list(string)
  default     = []
}
