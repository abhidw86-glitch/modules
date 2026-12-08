variable "automation_accounts" {
  description = "Azure Automation accounts to create."
  type = map(object({
    name                          = string
    resource_group_name           = string
    location                      = optional(string, "centralindia")
    sku_name                      = optional(string, "Basic")
    local_authentication_enabled  = optional(bool, true)
    public_network_access_enabled = optional(bool, true)
    identity_type                 = optional(string, "SystemAssigned")
    tags                          = optional(map(string), {})
  }))
  default = {}
}
