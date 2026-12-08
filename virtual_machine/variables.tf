variable "admin_password" {
  description = "Admin password for Windows VMs. Pass through a secret variable/TF_VAR_vm_admin_password."
  type        = string
  sensitive   = true
}

variable "windows_vms" {
  description = "Windows virtual machines. SQL installation/configuration is intentionally out of scope."
  type = map(object({
    name                = string
    computer_name       = string
    resource_group_name = string
    location            = string
    subnet_id           = string
    private_ip_address  = optional(string)
    size                = string
    admin_username      = optional(string, "azureadmin")
    zone                = optional(string)
    tags                = optional(map(string), {})
    os_disk_type        = optional(string, "Premium_LRS")
  }))
  default = {}
}
