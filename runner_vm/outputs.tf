output "ids" {
  description = "IDs of the runner virtual machines."
  value       = { for key, vm in azurerm_linux_virtual_machine.this : key => vm.id }
}

output "private_ip_addresses" {
  description = "Private IP addresses assigned to the runner virtual machines."
  value       = { for key, nic in azurerm_network_interface.this : key => nic.ip_configuration[0].private_ip_address }
}

output "principal_ids" {
  description = "System-assigned identity principal IDs for the runner virtual machines."
  value       = { for key, vm in azurerm_linux_virtual_machine.this : key => vm.identity[0].principal_id }
}
