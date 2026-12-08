variable "site_recovery_vaults" {
  description = "Recovery Services vaults used for Azure Site Recovery."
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

variable "replication_policies" {
  description = "Optional Site Recovery replication policies. Each policy references a site_recovery_vaults key."
  type = map(object({
    name                                                 = string
    resource_group_name                                  = string
    vault_key                                            = string
    recovery_point_retention_in_minutes                  = optional(number, 1440)
    application_consistent_snapshot_frequency_in_minutes = optional(number, 60)
  }))
  default = {}
}
