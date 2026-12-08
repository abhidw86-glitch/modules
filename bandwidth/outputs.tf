output "ids" {
  description = "ExpressRoute circuit IDs keyed by input key."
  value       = { for key, circuit in azurerm_express_route_circuit.this : key => circuit.id }
}

output "service_keys" {
  description = "ExpressRoute service keys keyed by input key."
  value       = { for key, circuit in azurerm_express_route_circuit.this : key => circuit.service_key }
  sensitive   = true
}
