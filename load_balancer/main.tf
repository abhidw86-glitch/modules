resource "azurerm_lb" "this" {
  for_each = var.load_balancers

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = each.value.sku
  sku_tier            = each.value.sku_tier
  edge_zone           = each.value.edge_zone
  tags                = each.value.tags

  dynamic "frontend_ip_configuration" {
    for_each = each.value.frontends
    content {
      name                          = frontend_ip_configuration.value.name
      public_ip_address_id          = frontend_ip_configuration.value.public_ip_address_id
      private_ip_address            = frontend_ip_configuration.value.private_ip_address
      private_ip_address_allocation = frontend_ip_configuration.value.private_ip_address_allocation
      subnet_id                     = frontend_ip_configuration.value.subnet_id
      zones                         = frontend_ip_configuration.value.zones
    }
  }
}

resource "azurerm_lb_backend_address_pool" "this" {
  for_each = var.backend_pools

  name            = each.value.name
  loadbalancer_id = azurerm_lb.this[each.value.load_balancer_key].id
}

resource "azurerm_lb_probe" "this" {
  for_each = var.probes

  name                = each.value.name
  loadbalancer_id     = azurerm_lb.this[each.value.load_balancer_key].id
  protocol            = each.value.protocol
  port                = each.value.port
  request_path        = each.value.request_path
  interval_in_seconds = each.value.interval_in_seconds
  number_of_probes    = each.value.number_of_probes
}

resource "azurerm_lb_rule" "this" {
  for_each = var.rules

  name                           = each.value.name
  loadbalancer_id                = azurerm_lb.this[each.value.load_balancer_key].id
  frontend_ip_configuration_name = each.value.frontend_ip_configuration_name
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.this[each.value.backend_pool_key].id]
  probe_id                       = azurerm_lb_probe.this[each.value.probe_key].id
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  # enable_floating_ip is not supported by azurerm_lb_rule; intentionally omitted.
  idle_timeout_in_minutes        = each.value.idle_timeout_in_minutes
}
