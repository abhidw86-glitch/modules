output "zone_ids" {
  description = "IDs of the created private DNS zones."
  value       = { for key, zone in azurerm_private_dns_zone.this : key => zone.id }
}

output "link_ids" {
  description = "IDs of the created private DNS zone virtual network links."
  value       = { for key, link in azurerm_private_dns_zone_virtual_network_link.this : key => link.id }
}
