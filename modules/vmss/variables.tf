variable "rg_name" {
  default = "rg-vmss-demo"
}

variable "location" {
  default = "Central India"
}

variable "vnet_name" {
  default = "demo-vnet"
}

variable "subnet_name" {
  default = "app-subnet"
}

variable "admin_username" {}
variable "admin_password" {
  sensitive = true
}