############################
### ###
######  #######
############################

# Create key vault
resource "azurerm_key_vault" "key_vault" {

  for_each = {for kv in var.key_vault : kv.name => kv}

  name                            = each.value.name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  sku_name                        = each.value.sku
  tenant_id                       = each.value.tenant_id
  soft_delete_retention_days      = each.value.soft_delete_retention_days
  purge_protection_enabled        = each.value.purge_protection_enabled
  public_network_access_enabled   = each.value.public_network_access_enabled
  enabled_for_deployment          = each.value.enabled_for_deployment
  enabled_for_disk_encryption     = each.value.enabled_for_disk_encryption
  enabled_for_template_deployment = each.value.enabled_for_template_deployment
  tags                            = each.value.tags
  rbac_authorization_enabled     = each.value.enable_rbac_authorization == null ? false : each.value.enable_rbac_authorization

  dynamic "access_policy" {
    for_each = each.value.access_policy
    content {
      tenant_id               = access_policy.value["tenant_id"]
      object_id               = access_policy.value["object_id"]
      secret_permissions      = access_policy.value["secret_permissions"]
      key_permissions         = access_policy.value["key_permissions"]
      certificate_permissions = access_policy.value["certificate_permissions"]
   }
 }

  network_acls {
    default_action             = each.value.default_action
    virtual_network_subnet_ids = each.value.virtual_network_subnet_ids
    ip_rules                   = each.value.ip_rules
    bypass                     = each.value.bypass
 }
}

data "azuread_user" "kv_rbac_user" {
  for_each = {
    for rbac_key, rbac_value in var.key_vault_rbac :
    rbac_key => rbac_value if rbac_value.principal_type == "User"
 }
  user_principal_name = each.value.principal_name
}

data "azuread_group" "kv_rbac_group" {
  for_each = {
    for rbac_key, rbac_value in var.key_vault_rbac :
    rbac_key => rbac_value if rbac_value.principal_type == "Group"
 }
  display_name = each.value.principal_name
}

data "azuread_service_principal" "kv_rbac_sp" {
  for_each = {
    for rbac_key, rbac_value in var.key_vault_rbac :
    rbac_key => rbac_value if rbac_value.principal_type == "ServicePrincipal"
 }
  display_name = each.value.principal_name
}

resource "azurerm_role_assignment" "kv_rbac_assignment" {
  for_each             = var.key_vault_rbac
  scope                = azurerm_key_vault.key_vault[each.value.name].id
  role_definition_name = each.value.role_definition_name

  principal_id = lookup(
    merge(
      data.azuread_user.kv_rbac_user,
      data.azuread_group.kv_rbac_group,
      data.azuread_service_principal.kv_rbac_sp
    ),
    each.key,
    null
  ).object_id
  depends_on = [azurerm_key_vault.key_vault]
}