output "virtual_network_ids" {
  description = "IDs of the created virtual networks."
  value       = { (azurerm_virtual_network.Vnet.name)= azurerm_virtual_network.Vnet.id }
}

output "subnet_ids" {
  description = "Subnet IDs keyed by virtual-network and subnet keys."
  value       = { for key, subnet in azurerm_subnet.Subnets : key => subnet.id }
}
