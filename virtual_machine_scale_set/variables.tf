variable "virtual_machine_scale_sets" {
  description = "Linux Virtual Machine Scale Sets to create."
  type = map(object({
    name                            = string
    resource_group_name             = string
    subnet_id                       = string
    sku                             = string
    instances                       = optional(number, 1)
    location                        = optional(string, "centralindia")
    admin_username                  = optional(string, "azureadmin")
    disable_password_authentication = optional(bool, true)
    admin_ssh_public_key            = optional(string)
    computer_name_prefix            = optional(string)
    zone_balance                    = optional(bool, false)
    zones                           = optional(list(string))
    overprovision                   = optional(bool, true)
    upgrade_mode                    = optional(string, "Manual")
    image_publisher                 = optional(string, "Canonical")
    image_offer                     = optional(string, "0001-com-ubuntu-server-jammy")
    image_sku                       = optional(string, "22_04-lts-gen2")
    image_version                   = optional(string, "latest")
    os_disk_storage_account_type    = optional(string, "Premium_LRS")
    os_disk_caching                 = optional(string, "ReadWrite")
    network_interface_name          = optional(string, "primary")
    ip_configuration_name           = optional(string, "internal")
    tags                            = optional(map(string), {})
  }))
  default = {}
}

variable "admin_passwords" {
  description = "Optional VMSS admin passwords keyed by virtual_machine_scale_sets key."
  type        = map(string)
  sensitive   = true
  default     = {}
}
