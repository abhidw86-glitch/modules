output "ids" {
  description = "Private Endpoint IDs keyed by input key."
  value       = { for key, endpoint in azurerm_private_endpoint.this : key => endpoint.id }
}

output "network_interface_ids" {
  description = "Private Endpoint network interface IDs keyed by input key."
  value       = { for key, endpoint in azurerm_private_endpoint.this : key => endpoint.network_interface[0].id }
}
