# ============================================================
# Create Resource Groups
# ============================================================

resource "azurerm_resource_group" "rg" {
  for_each = var.create_RG ? var.RG : {}

  name     = each.value.name
  location = each.value.location
  tags     = each.value.tags
}


# ============================================================
# Built-in Azure Policy
#
# "Inherit a tag from the resource group"
# ============================================================

data "azurerm_policy_definition" "inherit_rg_tag" {
  display_name = "Inherit a tag from the resource group"
}


# ============================================================
# Build one policy assignment per tag per RG
# ============================================================

locals {
  rg_tag_assignments = {
    for item in flatten([
      for rg_key, rg in azurerm_resource_group.rg : [
        for tag_name, tag_value in rg.tags : {
          key = "${rg_key}-${tag_name}"

          rg_key    = rg_key
          rg_id     = rg.id
          rg_name   = rg.name
          location  = rg.location

          tag_name  = tag_name
          tag_value = tag_value
        }
      ]
    ]) :

    item.key => item
  }
}


# ============================================================
# Assign tag inheritance policy to the RG
# ============================================================

resource "azurerm_resource_group_policy_assignment" "inherit_rg_tags" {
  for_each = local.rg_tag_assignments

  name = "inherit-${substr(md5(each.key), 0, 12)}"

  display_name = "Inherit RG tag - ${each.value.tag_name}"

  description = "Adds or replaces '${each.value.tag_name}' on resources with the value from resource group '${each.value.rg_name}'."

  resource_group_id    = each.value.rg_id
  policy_definition_id = data.azurerm_policy_definition.inherit_rg_tag.id

  location = each.value.location

  parameters = jsonencode({
    tagName = {
      value = each.value.tag_name
    }
  })

  identity {
    type = "SystemAssigned"
  }
}