resource "azurerm_recovery_services_vault" "this" {
  for_each = var.site_recovery_vaults

  name                          = each.value.name
  location                      = each.value.location
  resource_group_name           = each.value.resource_group_name
  sku                           = each.value.sku
  storage_mode_type             = each.value.storage_mode_type
  cross_region_restore_enabled  = each.value.cross_region_restore_enabled
  public_network_access_enabled = each.value.public_network_access_enabled
  tags                          = each.value.tags

  dynamic "identity" {
    for_each = each.value.identity_type == null ? [] : [each.value.identity_type]
    content {
      type = identity.value
    }
  }
}

resource "azurerm_site_recovery_replication_policy" "this" {
  for_each = var.replication_policies

  name                                                 = each.value.name
  resource_group_name                                  = each.value.resource_group_name
  recovery_vault_name                                  = azurerm_recovery_services_vault.this[each.value.vault_key].name
  recovery_point_retention_in_minutes                  = each.value.recovery_point_retention_in_minutes
  application_consistent_snapshot_frequency_in_minutes = each.value.application_consistent_snapshot_frequency_in_minutes

  depends_on = [azurerm_recovery_services_vault.this]
}
