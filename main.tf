module "rg" {
  source   = "./modules/resource_group"
  rg_name  = var.rg_name
  location = var.location
}

module "network" {
  source              = "./modules/networking"
  rg_name             = module.rg.rg_name
  location            = module.rg.location
  vnet_name           = var.vnet_name
  subnet_name         = var.subnet_name

  depends_on = [module.rg]
}

module "lb" {
  source              = "./modules/load_balancer"
  rg_name             = module.rg.rg_name
  location            = module.rg.location
  backend_pool_name   = "vmss-backend"

  depends_on = [module.network]
}

module "vmss" {
  source              = "./modules/vmss"

  rg_name             = module.rg.rg_name
  location            = module.rg.location

  subnet_id           = module.network.subnet_id
  backend_pool_id     = module.lb.backend_pool_id

  admin_username      = var.admin_username
  admin_password      = var.admin_password

  depends_on = [module.lb]
}