variable "virtual_wans" {
  description = "Azure Virtual WANs to create."
  type = map(object({
    name                              = string
    resource_group_name               = string
    location                          = optional(string, "centralindia")
    type                              = optional(string, "Standard")
    disable_vpn_encryption            = optional(bool, false)
    allow_branch_to_branch_traffic    = optional(bool, true)
    office365_local_breakout_category = optional(string)
    tags                              = optional(map(string), {})
  }))
  default = {}
}

variable "virtual_hubs" {
  description = "Virtual Hubs attached to virtual_wans by input key."
  type = map(object({
    name                = string
    resource_group_name = string
    virtual_wan_key     = string
    address_prefix      = string
    location            = optional(string, "centralindia")
    sku                 = optional(string, "Standard")
    tags                = optional(map(string), {})
  }))
  default = {}
}
