############################
### ###
###### Version 1.1.0 #######
############################

# Storage account creation 
resource "azurerm_storage_account" "strg_account" {

  for_each = {for sa in var.storage-account : sa.storage_name => sa}

  name                            = lower(each.value.storage_name)
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  account_tier                    = each.value.account_tier
  account_replication_type        = each.value.account_replication_type
  account_kind                    = each.value.account_kind
  access_tier                     = each.value.access_tier
  # Policy: Storage accounts should have the specified minimum TLS version.
  min_tls_version                 = each.value.min_tls_version
  # Policy: Storage account public access should be disallowed.
  allow_nested_items_to_be_public = each.value.allow_blob_public_access
  # Policies: Secure transfer should be enabled; configure secure transfer of data.
  https_traffic_only_enabled      = each.value.enable_https_traffic_only
  # Policy: Storage accounts should prevent shared key access.
  shared_access_key_enabled       = each.value.shared_access_key_enabled
  # tags                            = each.value.tags
      tags = {

 }
  
  # Policy: Storage accounts should disable public network access.
  public_network_access_enabled    = each.value.public_network_access

  blob_properties {
    delete_retention_policy {
      days = each.value.blob_retention
   }
    container_delete_retention_policy {
      days = each.value.container_retention
   }
 }

  # Policy: Storage accounts should restrict network access.
  network_rules {
    default_action             = each.value.default_network_access
    bypass                     = each.value.network_bypass
    virtual_network_subnet_ids = each.value.subnet_ids
    ip_rules                   = each.value.ip_rules
  }
}

# Storage acount container creation

resource "azurerm_storage_container" "test_strg_container" {
  count                 = length(var.storage_account_containers)
  name                  = var.storage_account_containers[count.index].container_name
  storage_account_name = azurerm_storage_account.strg_account[var.storage_account_containers[count.index].storage_account_name].name
  container_access_type = "private"
  depends_on = [ azurerm_storage_account.strg_account ]
}

resource "azurerm_private_endpoint" "storage_pe" {

for_each = {
  for sa in var.storage-account :
  sa.storage_name => sa if try(sa.private_endpoint_subnet_id, null) != null
}

  name                = "pe-${each.value.storage_name}"
  location            = azurerm_storage_account.strg_account[each.key].location
  resource_group_name = azurerm_storage_account.strg_account[each.key].resource_group_name
  subnet_id           = each.value.private_endpoint_subnet_id

  private_service_connection {
    name                           = "psc-${each.value.storage_name}"
    private_connection_resource_id = azurerm_storage_account.strg_account[each.key].id
    subresource_names              = ["blob"]
    is_manual_connection           = false
 }

  private_dns_zone_group {
    name = "storage-dns"

    private_dns_zone_ids = [
      var.private_dns_zone_id
    ]
 }
  depends_on = [ azurerm_storage_account.strg_account ]
}

