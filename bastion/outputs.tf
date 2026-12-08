output "ids" {
  description = "Bastion host IDs keyed by input key."
  value       = { for key, bastion in azurerm_bastion_host.this : key => bastion.id }
}

output "dns_names" {
  description = "Bastion host DNS names keyed by input key."
  value       = { for key, bastion in azurerm_bastion_host.this : key => bastion.dns_name }
}
