variable "rgsforvnet" {}

resource "azurerm_resource_group" "sitaram" {
    for_each = var.rgsforvnet
    name = each.value.name
    location = each.value.location
  
}
resource "azurerm_resource_group" "sitaram1" {
    for_each = var.rgsforvnet
    name = each.value.name
    location = each.value.location
  
}