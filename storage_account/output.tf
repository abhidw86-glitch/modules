############################
### ###
###### Version 1.1.0 #######
############################

# The output variables for the modules
output "storage_account_name" {
  value       = { for idx, sa in azurerm_storage_account.strg_account : idx => sa.name }
  description = "The name of the Storage Account."
}

output "id" {
  value       = { for idx, sa in azurerm_storage_account.strg_account : idx => sa.id }
  description = "The ID of the Storage Account."
}

output "container_name" {
  value       = [for container in azurerm_storage_container.test_strg_container : container.name]
  description = "Names of the created private containers."
}