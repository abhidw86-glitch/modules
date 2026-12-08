resource "azurerm_bastion_host" "this" {
  for_each = var.bastion_hosts

  name                   = each.value.name
  location               = each.value.location
  resource_group_name    = each.value.resource_group_name
  sku                    = each.value.sku
  copy_paste_enabled     = each.value.copy_paste_enabled
  file_copy_enabled      = each.value.file_copy_enabled
  ip_connect_enabled     = each.value.ip_connect_enabled
  scale_units            = each.value.scale_units
  shareable_link_enabled = each.value.shareable_link_enabled
  tunneling_enabled      = each.value.tunneling_enabled
  tags                   = each.value.tags

  ip_configuration {
    name                 = each.value.ip_configuration_name
    subnet_id            = each.value.subnet_id
    public_ip_address_id = each.value.public_ip_address_id
  }
}
