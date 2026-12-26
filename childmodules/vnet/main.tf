variable "vnet_new" {}

resource "azurerm_virtual_network" "virtualnetwork1" {
    for_each = var.vnet_new
    name = each.value.name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    address_space = ["10.0.0.0/16"]
  
}