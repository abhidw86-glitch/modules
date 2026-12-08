resource "azurerm_network_interface" "this" {
  for_each = var.domain_controllers

  name                = "nic-${each.value.name}"
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address            = each.value.private_ip_address
  }
}

resource "azurerm_windows_virtual_machine" "this" {
  for_each = var.domain_controllers

  name                = each.value.name
  computer_name       = each.value.computer_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.this[each.key].id
  ]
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

resource "azurerm_virtual_machine_extension" "promote_to_domain_controller" {
  for_each = var.domain_controllers

  name                       = "configure-active-directory"
  virtual_machine_id         = azurerm_windows_virtual_machine.this[each.key].id
  publisher                  = "Microsoft.Compute"
  type                       = "CustomScriptExtension"
  type_handler_version       = "1.10"
  auto_upgrade_minor_version = true

  protected_settings = jsonencode({
    commandToExecute = format(
      "powershell.exe -NoProfile -ExecutionPolicy Bypass -Command \"if (-not (Install-WindowsFeature AD-Domain-Services -IncludeManagementTools).Success) { exit 1 }; $password = ConvertTo-SecureString '%s' -AsPlainText -Force; Install-ADDSForest -DomainName '%s' -SafeModeAdministratorPassword $password -NoRebootOnCompletion -Force; if ($?) { shutdown.exe /r /t 60 /f } else { exit 1 }\"",
      replace(var.safe_mode_passwords[each.key], "'", "''"),
      replace(each.value.domain_name, "'", "''")
    )
  })
}
