variable "express_route_circuits" {
  description = "ExpressRoute circuits to create for dedicated network bandwidth."
  type = map(object({
    name                  = string
    resource_group_name   = string
    location              = optional(string, "centralindia")
    service_provider_name = string
    peering_location      = string
    bandwidth_in_mbps     = number
    sku_tier              = optional(string, "Standard")
    sku_family            = optional(string, "MeteredData")
    tags                  = optional(map(string), {})
  }))
  default = {}
}
