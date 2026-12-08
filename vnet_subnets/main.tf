resource "azurerm_virtual_network" "Vnet" {
  name                = var.Vnet.vnet_name
  address_space       = var.Vnet.address_space_vnet
  location            = var.Vnet.location_vnet
  resource_group_name = var.Vnet.resource_group_name_vnet
  tags                = var.Vnet.tags
  dns_servers         = var.Vnet.dns_servers
  lifecycle {
    ignore_changes = [ tags ]
  }
}

resource "azurerm_subnet" "Subnets" {
  for_each             = {for snet in var.subnets : snet.subnet_name => snet}
  name                 = each.value.subnet_name
  resource_group_name  = azurerm_virtual_network.Vnet.resource_group_name
  virtual_network_name = azurerm_virtual_network.Vnet.name
  address_prefixes     = each.value.address_prefix
  // private_endpoint_network_policies = each.value.private_endpoint_network_policies
  private_link_service_network_policies_enabled = each.value.private_link_service_network_policies_enabled
  #TAKE input from sahrukh bhai
  # service_endpoints = each.value.service_endpoints
  default_outbound_access_enabled = each.value.default_outbound_access_enabled
  #service_endpoint_policy_ids = each.value.service_endpoint_policy_ids
  dynamic "delegation" {
    for_each = each.value.delegation != null ? each.value.delegation : []
    content {
      name = delegation.value["delegation_name"]

      service_delegation {
        name    = delegation.value["service_name"]
        actions = delegation.value["service_actions"]
     }
   }
 }
}
