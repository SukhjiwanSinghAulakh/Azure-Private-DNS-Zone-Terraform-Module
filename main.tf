resource "azurerm_private_dns_zone" "dns" {
  for_each = var.private_dns_zones

  name = each.value.name

  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  tags = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts.create == null ? [] : [1]

    content {
      create = each.value.timeouts.create
      read   = each.value.timeouts.read
      update = each.value.timeouts.update
      delete = each.value.timeouts.delete
    }
  }
}

resource "azurerm_private_dns_zone_virtual_network_link" "link" {
  for_each = var.private_dns_zones

  name = "${each.key}-vnet-link"

  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  private_dns_zone_name = azurerm_private_dns_zone.dns[each.key].name

  virtual_network_id = data.azurerm_virtual_network.vnet[each.key].id

  registration_enabled = each.value.registration_enabled

  tags = each.value.tags
}