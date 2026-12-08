resource "azurerm_recovery_services_vault" "this" {
  for_each = var.recovery_vaults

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

resource "azurerm_backup_policy_vm" "this" {
  for_each = var.vm_backup_policies

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  recovery_vault_name = azurerm_recovery_services_vault.this[each.value.vault_key].name
  timezone            = each.value.timezone

  backup {
    frequency = each.value.frequency
    time      = each.value.time
  }

  retention_daily {
    count = each.value.daily_retention_count
  }

  dynamic "retention_weekly" {
    for_each = each.value.weekly_retention_count == null ? [] : [each.value.weekly_retention_count]
    content {
      count    = retention_weekly.value
      weekdays = each.value.weekly_retention_weekdays
    }
  }

  depends_on = [azurerm_recovery_services_vault.this]
}
