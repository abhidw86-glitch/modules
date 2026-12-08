variable "recovery_vaults" {
  description = "Recovery Services vaults used for Azure Backup."
  type = map(object({
    name                          = string
    resource_group_name           = string
    location                      = optional(string, "centralindia")
    sku                           = optional(string, "Standard")
    storage_mode_type             = optional(string, "GeoRedundant")
    cross_region_restore_enabled  = optional(bool, false)
    public_network_access_enabled = optional(bool, true)
    identity_type                 = optional(string, "SystemAssigned")
    tags                          = optional(map(string), {})
  }))
  default = {}
}

variable "vm_backup_policies" {
  description = "Optional VM backup policies. Each policy references a recovery_vaults key."
  type = map(object({
    name                      = string
    resource_group_name       = string
    vault_key                 = string
    timezone                  = optional(string, "UTC")
    frequency                 = optional(string, "Daily")
    time                      = optional(string, "23:00")
    daily_retention_count     = optional(number, 30)
    weekly_retention_count    = optional(number)
    weekly_retention_weekdays = optional(list(string), ["Sunday"])
  }))
  default = {}
}
