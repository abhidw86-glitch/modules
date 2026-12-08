resource "azurerm_linux_virtual_machine_scale_set" "this" {
  for_each = var.virtual_machine_scale_sets

  name                            = each.value.name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  sku                             = each.value.sku
  instances                       = each.value.instances
  admin_username                  = each.value.admin_username
  admin_password                  = lookup(var.admin_passwords, each.key, null)
  disable_password_authentication = each.value.disable_password_authentication
  computer_name_prefix            = each.value.computer_name_prefix
  zone_balance                    = each.value.zone_balance
  zones                           = each.value.zones
  overprovision                   = each.value.overprovision
  upgrade_mode                    = each.value.upgrade_mode
  tags                            = each.value.tags

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }

  os_disk {
    storage_account_type = each.value.os_disk_storage_account_type
    caching              = each.value.os_disk_caching
  }

  network_interface {
    name    = each.value.network_interface_name
    primary = true

    ip_configuration {
      name      = each.value.ip_configuration_name
      primary   = true
      subnet_id = each.value.subnet_id
    }
  }

  dynamic "admin_ssh_key" {
    for_each = each.value.admin_ssh_public_key == null ? [] : [each.value.admin_ssh_public_key]
    content {
      username   = each.value.admin_username
      public_key = admin_ssh_key.value
    }
  }
}
