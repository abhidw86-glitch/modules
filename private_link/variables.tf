variable "private_endpoints" {
  description = "Private Endpoints and their private service connections."
  type = map(object({
    name                           = string
    resource_group_name            = string
    location                       = optional(string, "centralindia")
    subnet_id                      = string
    private_connection_resource_id = string
    subresource_names              = optional(list(string), [])
    connection_name                = optional(string, "private-service-connection")
    is_manual_connection           = optional(bool, false)
    request_message                = optional(string)
    custom_network_interface_name  = optional(string)
    private_dns_zone_group_name    = optional(string, "default")
    private_dns_zone_ids           = optional(list(string))
    tags                           = optional(map(string), {})
  }))
  default = {}
}
