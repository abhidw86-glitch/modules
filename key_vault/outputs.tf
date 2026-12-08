############################
### ###
######  #######
############################

output "kv_id" {
  value       = {for kv in azurerm_key_vault.key_vault : kv.name => kv.id}
  description = "Key vault ID"
}

output "kv_uri" {
  value       = {for kv in azurerm_key_vault.key_vault : kv.name => kv.vault_uri}
  description = "Key vault URI"
}