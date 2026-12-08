output "ids" {
  description = "Virtual Machine Scale Set IDs keyed by input key."
  value       = { for key, scale_set in azurerm_linux_virtual_machine_scale_set.this : key => scale_set.id }
}

output "unique_ids" {
  description = "Unique IDs of instances in each scale set."
  value       = { for key, scale_set in azurerm_linux_virtual_machine_scale_set.this : key => scale_set.unique_id }
}
