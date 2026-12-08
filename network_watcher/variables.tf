variable "network_watchers" {
  description = "Azure Network Watchers to create."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = optional(string, "centralindia")
    tags                = optional(map(string), {})
  }))
  default = {}
}
