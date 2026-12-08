variable "private_dns_zones" {
  description = "Private DNS zones to create."
  type = map(object({
    name                = string
    resource_group_name = string
    tags                = optional(map(string), {})
  }))
  default = {}
}

variable "private_dns_zone_links" {
  description = "Virtual network links to private DNS zones."
  type = map(object({
    name                 = string
    zone_key             = string
    virtual_network_id   = string
    registration_enabled = optional(bool, false)
    tags                 = optional(map(string), {})
  }))
  default = {}
}
