output "vault_ids" {
  description = "Site Recovery vault IDs keyed by input key."
  value       = { for key, vault in azurerm_recovery_services_vault.this : key => vault.id }
}

output "vault_names" {
  description = "Site Recovery vault names keyed by input key."
  value       = { for key, vault in azurerm_recovery_services_vault.this : key => vault.name }
}

output "replication_policy_ids" {
  description = "Site Recovery replication policy IDs keyed by input key."
  value       = { for key, policy in azurerm_site_recovery_replication_policy.this : key => policy.id }
}
