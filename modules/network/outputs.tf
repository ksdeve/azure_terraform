output "nic_id" {
  description = "ID de la network interface"
  value       = azurerm_network_interface.nic.id
}

output "rg_name" {
  description = "Nom du resource group"
  value       = azurerm_resource_group.rg.name
}

output "public_ip_address" {
  description = "Adresse IP publique"
  value       = azurerm_public_ip.pip.ip_address
}

output "private_ip_address" {
  description = "Adresse IP privée"
  value       = azurerm_network_interface.nic.private_ip_address
}
