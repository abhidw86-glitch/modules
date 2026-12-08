variable "load_balancers" {
  description = "Azure Load Balancers and their frontend configurations."
  type = map(object({
    name                = string
    resource_group_name = string
    location            = optional(string, "centralindia")
    sku                 = optional(string, "Standard")
    sku_tier            = optional(string, "Regional")
    edge_zone           = optional(string)
    tags                = optional(map(string), {})
    frontends = optional(list(object({
      name                          = string
      public_ip_address_id          = optional(string)
      private_ip_address            = optional(string)
      private_ip_address_allocation = optional(string, "Dynamic")
      subnet_id                     = optional(string)
      zones                         = optional(list(string))
    })), [])
  }))
  default = {}
}

variable "backend_pools" {
  description = "Load Balancer backend address pools."
  type = map(object({
    name              = string
    load_balancer_key = string
  }))
  default = {}
}

variable "probes" {
  description = "Load Balancer health probes."
  type = map(object({
    name                = string
    load_balancer_key   = string
    protocol            = string
    port                = number
    request_path        = optional(string)
    interval_in_seconds = optional(number, 15)
    number_of_probes    = optional(number, 2)
  }))
  default = {}
}

variable "rules" {
  description = "Load Balancer rules connecting frontends, backend pools, and probes."
  type = map(object({
    name                           = string
    load_balancer_key              = string
    frontend_ip_configuration_name = string
    backend_pool_key               = string
    probe_key                      = string
    protocol                       = string
    frontend_port                  = number
    backend_port                   = number
    idle_timeout_in_minutes        = optional(number, 4)
  }))
  default = {}
}
