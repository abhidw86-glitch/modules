output "ids" {
  value = { for k, v in azurerm_windows_virtual_machine.vm : k => v.id }
}

output "private_ip_addresses" {
  value = {
    for k, v in azurerm_network_interface.nic : k => v.ip_configuration[0].private_ip_address
  }
}