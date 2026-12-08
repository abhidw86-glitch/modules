############################
### ###
######  #######
############################

variable "key_vault" {

  description = "This variable is for creation of key vault along with access policies."

  type = map(object({

    # Key vault name: A string of 3 to 24 characters that can contain only numbers (0-9), letters (a-z, A-Z), and hyphens (-)
    name = string

    # The resource group name under which the key vault would be deployed
    resource_group_name = string

    # Specify the Azure location
    location = optional(string, "centralindia")

    # The Name of the SKU used for this Key Vault. 
    # Possible values are standard and premium
    sku = string

    # Specify the tenant id 
    tenant_id = optional(string, "f59cd7ef-2306-47be-9ab4-25d65b6a95db")

    # The number of days that items should be retained for once soft-deleted. 
    # This value can be between 7 and 90 days
    # This field can only be configured one time and cannot be updated.
    soft_delete_retention_days = optional(number, 7)

    # Is Purge Protection enabled for this Key Vault. 
    # Once Purge Protection has been Enabled it's not possible to Disable it
    purge_protection_enabled = optional(bool, true)

    # Whether public network access is allowed for this Key Vault
    public_network_access_enabled = optional(bool, true)

    # Define the default action to use when no rules match from ip_rules / virtual_network_subnet_ids
    # Possible values are Allow and Deny
    #default_action                      = optional(string, "Deny")
    default_action = optional(string, "Allow")

    # Specifies which traffic can bypass the network rules
    # Possible values are AzureServices and None
    bypass = optional(string, "AzureServices")

    # One or more Subnet IDs which should be able to access this Key Vault
    virtual_network_subnet_ids = optional(list(string))

    # One or more IP Addresses, or CIDR Blocks which should be able to access the Key Vault
    ip_rules = optional(list(string))

    # Boolean flag to specify whether Azure Virtual Machines are permitted to retrieve certificates stored as secrets from the key vault.
    enabled_for_deployment = optional(bool, true)

    # Boolean flag to specify whether Azure Disk Encryption is permitted to retrieve secrets from the vault and unwrap keys.
    enabled_for_disk_encryption = optional(bool, true)

    # Boolean flag to specify whether Azure Resource Manager is permitted to retrieve secrets from the key vault.
    enabled_for_template_deployment = optional(bool, true)

    # Define the tags
    tags = map(string)

    # Define RBAC to be enabled or not
    enable_rbac_authorization = optional(bool)
    # Define the access policy for the key vault
    access_policy = optional(list(object({

      # # Specify the subscription tenant id here 
      tenant_id = optional(string, "f59cd7ef-2306-47be-9ab4-25d65b6a95db")

      # # Specify the object id of the user/group/service principal that should have have permissions over the key vault
      object_id = optional(string)

      # # Specify the permissions for the secret that the object will have over the key vault
      secret_permissions = optional(list(string))

      # # Specify the permissions for the key that the object will have over the key vault
      key_permissions = optional(list(string))

      # # Specify the permissions for the certificate that the object will have over the key vault
      certificate_permissions = optional(list(string))

   })))
 }))
  default = {}
}

variable "key_vault_rbac" {
  description = "This variable is for assignment of RBAC permissions to the key vault."
  type = map(object({
    # Define the name of the key vault
    name                 = string
    role_definition_name = string
    principal_type       = string # "User", "Group", "ServicePrincipal"
    principal_name       = string # Azure AD user, group, or SPN name
 }))
  default = {}
}