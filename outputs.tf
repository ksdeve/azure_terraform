output "nic_id" {
	description = "ID de la network interface (module network)"
	value       = module.network.nic_id
}

output "rg_name" {
	description = "Nom du resource group (module network)"
	value       = module.network.rg_name
}

output "public_ip" {
	description = "Adresse IP publique (module network)"
	value       = module.network.public_ip_address
}

output "private_ip" {
	description = "Adresse IP privée (module network)"
	value       = module.network.private_ip_address
}