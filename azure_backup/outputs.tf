output "vault_ids" {
  description = "Recovery Services vault IDs keyed by input key."
  value       = { for key, vault in azurerm_recovery_services_vault.this : key => vault.id }
}

output "vault_names" {
  description = "Recovery Services vault names keyed by input key."
  value       = { for key, vault in azurerm_recovery_services_vault.this : key => vault.name }
}

output "backup_policy_ids" {
  description = "VM backup policy IDs keyed by input key."
  value       = { for key, policy in azurerm_backup_policy_vm.this : key => policy.id }
}
