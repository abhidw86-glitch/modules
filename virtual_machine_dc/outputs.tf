output "ids" {
  description = "IDs of the created domain-controller virtual machines."
  value       = { for key, vm in azurerm_windows_virtual_machine.this : key => vm.id }
}

output "private_ip_addresses" {
  description = "Private addresses assigned to domain controllers."
  value       = { for key, nic in azurerm_network_interface.this : key => nic.ip_configuration[0].private_ip_address }
}
