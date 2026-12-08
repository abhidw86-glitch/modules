output "load_balancer_ids" {
  description = "Load Balancer IDs keyed by input key."
  value       = { for key, load_balancer in azurerm_lb.this : key => load_balancer.id }
}

output "backend_pool_ids" {
  description = "Backend pool IDs keyed by input key."
  value       = { for key, pool in azurerm_lb_backend_address_pool.this : key => pool.id }
}

output "probe_ids" {
  description = "Health probe IDs keyed by input key."
  value       = { for key, probe in azurerm_lb_probe.this : key => probe.id }
}
