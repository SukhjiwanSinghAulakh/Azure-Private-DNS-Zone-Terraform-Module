data "azurerm_resource_group" "rg" {
  for_each = var.private_dns_zones

  name = each.value.resource_group_name
}

data "azurerm_virtual_network" "vnet" {
  for_each = var.private_dns_zones

  name                = each.value.virtual_network_name
  resource_group_name = each.value.vnet_resource_group_name
}