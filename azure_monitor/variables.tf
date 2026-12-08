variable "log_analytics_workspaces" {
  description = "Log Analytics workspaces to create."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = optional(string, "centralindia")
    sku                 = optional(string, "PerGB2018")
    retention_in_days   = optional(number, 30)
    daily_quota_gb      = optional(number, -1)
    tags                = optional(map(string), {})
  }))
  default = {}
}

variable "action_groups" {
  description = "Monitor action groups to create."
  type = map(object({
    name                = string
    resource_group_name = string
    short_name          = string
    enabled             = optional(bool, true)
    tags                = optional(map(string), {})
    email_receivers = optional(list(object({
      name                    = string
      email_address           = string
      use_common_alert_schema = optional(bool, true)
    })), [])
  }))
  default = {}
}
