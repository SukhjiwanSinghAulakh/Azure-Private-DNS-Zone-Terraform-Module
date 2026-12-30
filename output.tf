
output "private_dns_zone_ids" {
  description = "Private DNS Zone IDs"

  value = {
    for key, zone in azurerm_private_dns_zone.dns :
    key => zone.id
  }
}

output "private_dns_zone_names" {
  value = {
    for key, zone in azurerm_private_dns_zone.dns :
    key => zone.name
  }
}

output "private_dns_vnet_link_ids" {
  value = {
    for key, link in azurerm_private_dns_zone_virtual_network_link.link :
    key => link.id
  }
}
