#####################
variable "Vnet" {
  type = object({
    # Define the Vnet Name
    vnet_name = string

    # Define the location only if it is other than centralindia. 
    location_vnet = optional(string, "centralindia")

    # Define the resource group name where vnet will be created
    resource_group_name_vnet = string

    # Define Vnet address space
    address_space_vnet = list(string)

    #Define dns_servers if needed, it is optional
    dns_servers = optional(list(string))

    # Define tags for vnet
    tags = map(string)
 })


}



variable "subnets" {
  type = map(object({
    # Define the Subnet Name
subnet_name = string
# Define subnet address space
address_prefix = list(string)

#Enable or Disable network policies for the private link service on the subnet. Defaults to true.
private_link_service_network_policies_enabled = optional (bool)
#The list of Service endpoints to associate with the subnet. Possible values include:
#Microsoft.AzureActiveDirectory, Microsoft.AzureCosmosDB, Microsoft.ContainerRegistry, Microsoft.EventHub, Microsoft.KeyVault, Microsoft.ServiceBus, Microsoft.Sql, Microsoft.Storage, Microsoft.Storage.Global and Microsoft.Web. It is optional.
service_endpoints = optional(list(string))
private_endpoint_network_policies = optional (string)
#Use this if you want delegate any service to subnet
delegation = optional (list(object({
  #Name of delegation
delegation_name = string
#The name of service to delegate to.
service_name = string
#(Optional) A list of Actions which should be delegated. This list is specific to the service to delegate to. Possible values are Microsoft.Network/networkinterfaces/*, Microsoft.Network/publicIPAddresses/join/action, Microsoft.Network/publicIPAddresses/read, Microsoft.Network/virtualNetworks/read, Microsoft.Network/virtualNetworks/subnets/action, Microsoft.Network/virtualNetworks/subnets/join/action, Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action, and Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action.
service_actions = list(string)


})))
default_outbound_access_enabled = optional(bool, true)
 }))
  default = {}
}
