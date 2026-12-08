output "ids" {
  description = "Automation account resource IDs keyed by input key."
  value       = { for key, account in azurerm_automation_account.this : key => account.id }
}

output "names" {
  description = "Automation account names keyed by input key."
  value       = { for key, account in azurerm_automation_account.this : key => account.name }
}

output "principal_ids" {
  description = "System-assigned identity principal IDs keyed by input key."
  value       = { for key, account in azurerm_automation_account.this : key => try(account.identity[0].principal_id, null) }
}
