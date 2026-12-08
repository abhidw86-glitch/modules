variable "bastion_hosts" {
  description = "Azure Bastion hosts to create."
  type = map(object({
    name                   = string
    resource_group_name    = string
    location               = optional(string, "centralindia")
    subnet_id              = string
    public_ip_address_id   = string
    ip_configuration_name  = optional(string, "ipconfig")
    sku                    = optional(string, "Standard")
    copy_paste_enabled     = optional(bool, true)
    file_copy_enabled      = optional(bool, false)
    ip_connect_enabled     = optional(bool, false)
    scale_units            = optional(number, 2)
    shareable_link_enabled = optional(bool, false)
    tunneling_enabled      = optional(bool, false)
    tags                   = optional(map(string), {})
  }))
  default = {}
}
