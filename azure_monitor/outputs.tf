output "workspace_ids" {
  description = "Log Analytics workspace IDs keyed by input key."
  value       = { for key, workspace in azurerm_log_analytics_workspace.this : key => workspace.id }
}

output "workspace_names" {
  description = "Log Analytics workspace names keyed by input key."
  value       = { for key, workspace in azurerm_log_analytics_workspace.this : key => workspace.name }
}

output "action_group_ids" {
  description = "Monitor action group IDs keyed by input key."
  value       = { for key, group in azurerm_monitor_action_group.this : key => group.id }
}
