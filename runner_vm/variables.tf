variable "runner_vms" {
  description = "Private Ubuntu VMs intended to host manually registered GitHub Actions runners."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    subnet_id           = string
    ssh_public_key      = string
    size                = optional(string, "Standard_B2s")
    admin_username      = optional(string, "runneradmin")
    os_disk_type        = optional(string, "StandardSSD_LRS")
    tags                = optional(map(string), {})
  }))
  default = {}
}
