resource "azurerm_virtual_wan" "this" {
  for_each = var.virtual_wans

  name                              = each.value.name
  resource_group_name               = each.value.resource_group_name
  location                          = each.value.location
  type                              = each.value.type
  disable_vpn_encryption            = each.value.disable_vpn_encryption
  allow_branch_to_branch_traffic    = each.value.allow_branch_to_branch_traffic
  office365_local_breakout_category = each.value.office365_local_breakout_category
  tags                              = each.value.tags
}

resource "azurerm_virtual_hub" "this" {
  for_each = var.virtual_hubs

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  address_prefix      = each.value.address_prefix
  virtual_wan_id      = azurerm_virtual_wan.this[each.value.virtual_wan_key].id
  sku                 = each.value.sku
  tags                = each.value.tags
}
