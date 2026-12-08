output "ids" {
  description = "Network Watcher IDs keyed by input key."
  value       = { for key, watcher in azurerm_network_watcher.this : key => watcher.id }
}
