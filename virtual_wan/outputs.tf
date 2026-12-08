output "virtual_wan_ids" {
  description = "Virtual WAN IDs keyed by input key."
  value       = { for key, wan in azurerm_virtual_wan.this : key => wan.id }
}

output "virtual_hub_ids" {
  description = "Virtual Hub IDs keyed by input key."
  value       = { for key, hub in azurerm_virtual_hub.this : key => hub.id }
}
