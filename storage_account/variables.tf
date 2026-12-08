############################
### ###
###### Version 1.1.0 #######
############################

# Storage account varibale
variable "storage-account" {
  type = map(object({

    # Define the location only if it is other than centralindia. 
    location = optional(string, "centralindia")

    # Defines the resource group name 
    resource_group_name = string

    # Defines the Tier to use for this storage account. Valid options are Standard and Premium. For BlockBlobStorage and FileStorage accounts only Premium is valid.
    account_tier = string

    # Defines the type of replication to use for this storage account. Valid options are LRS, GRS, RAGRS, ZRS, GZRS and RAGZRS.
    account_replication_type = string

    # Defines the tags
    # tags                        = optional (map(string))       

    # Defines whether public network access is enabled. Defaults to false.
    public_network_access = optional(bool, false)

    # Defines the Kind of account. Valid options are BlobStorage, BlockBlobStorage, FileStorage, Storage and StorageV2. Defaults to StorageV2.
    account_kind = optional(string)

    # Defines the access tier for BlobStorage, FileStorage and StorageV2 accounts. Valid options are Hot and Cool
    access_tier = optional(string)

    # The minimum supported TLS version for the storage account. Possible values are TLS1_0, TLS1_1, and TLS1_2.
    min_tls_version = optional(string, "TLS1_2")

    # Allow or disallow public access to nested items such as blobs. Defaults to false.
    allow_blob_public_access = optional(bool, false)

    # Boolean flag which forces HTTPS if enabled
    enable_https_traffic_only = optional(bool, true)

    # Disallow Shared Key authorization for storage account access.
    shared_access_key_enabled = optional(bool, false)

    # Specifies the number of days that the blob should be retained, between 1 and 365 days.
    blob_retention = optional(string)

    # Specifies the number of days that the container should be retained, between 1 and 365 days.
    container_retention = optional(string)

    # Default network-rule action. Defaults to Deny.
    default_network_access = optional(string, "Deny")

    # Define the subnet ids that needs to be added in the network rules
    subnet_ids = optional(list(string), [])

    # Define the public IP address that needs to be added in the storage account network rules.
    ip_rules = optional(list(string), [])

    # Define Azure service exceptions for network rules.
    network_bypass = optional(list(string), ["AzureServices"])

    # Specify the complete, unique Azure storage account name.
    storage_name               = string
    private_endpoint_subnet_id = optional(string)

  }))
}

# List of containers in the specific storage accounts
variable "storage_account_containers" {
  description = "Private containers to create, using the actual storage account name."
  type = list(object({
    container_name       = string
    storage_account_name = string
  }))
  default = []
}

variable "private_dns_zone_id" {
  type = string
}
