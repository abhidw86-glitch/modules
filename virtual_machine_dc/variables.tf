variable "domain_controllers" {
  description = "Initial Windows domain controller to create a new AD DS forest."
  type = map(object({
    name                = string
    computer_name       = string
    domain_name         = string
    resource_group_name = string
    location            = string
    subnet_id           = string
    private_ip_address  = string
    size                = string
    admin_username      = optional(string, "azureadmin")
    os_disk_type        = optional(string, "Premium_LRS")
    tags                = optional(map(string), {})
  }))
  default = {}

  validation {
    condition     = length(var.domain_controllers) <= 1
    error_message = "Create only one initial forest domain controller per module instance."
  }
}

variable "admin_password" {
  description = "Local administrator password for the domain-controller VMs."
  type        = string
  sensitive   = true
}

variable "safe_mode_passwords" {
  description = "DSRM passwords keyed by domain controller key."
  type        = map(string)
  sensitive   = true
}
