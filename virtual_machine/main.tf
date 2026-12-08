resource "azurerm_network_interface" "nic" {
  for_each = var.windows_vms

  name                = "NIC-${each.value.name}"
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = each.value.private_ip_address == null ? "Dynamic" : "Static"
    private_ip_address            = each.value.private_ip_address
  }
}

resource "azurerm_windows_virtual_machine" "vm" {
  for_each = var.windows_vms

  name                = each.value.name
  computer_name       = each.value.computer_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]
  zone = each.value.zone
  tags = each.value.tags

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = each.value.os_disk_type
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}
