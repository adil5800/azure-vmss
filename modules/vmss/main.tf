resource "azurerm_linux_virtual_machine_scale_set" "this" {

  name                = "web-vmss"
  resource_group_name = var.rg_name
  location            = var.location

  sku                 = "Standard_B2s"
  instances           = 2

  admin_username      = var.admin_username
  admin_password      = var.admin_password

  disable_password_authentication = false

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  network_interface {
    name    = "vmssnic"
    primary = true

    ip_configuration {
      name      = "internal"

      primary   = true
      subnet_id = var.subnet_id

      load_balancer_backend_address_pool_ids = [
        var.backend_pool_id
      ]
    }
  }
}