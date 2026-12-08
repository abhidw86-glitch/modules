resource "azurerm_network_watcher" "this" {
  for_each = var.network_watchers

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags
}
