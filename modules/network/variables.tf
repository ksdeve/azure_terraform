variable "rg_name" {}
variable "location" {}
variable "vnet_name" {}
variable "vnet_address_space" {}
variable "subnet_name" {}
variable "subnet_address_prefix" {}
variable "vm_name" {}
variable "tags" {}
variable "ssh_allowed_cidr" {
	description = "CIDR autorisé pour SSH (par défaut ouvert à tous)"
	type        = string
	default     = "0.0.0.0/0"
}

variable "http_allowed_cidr" {
	description = "CIDR autorisé pour HTTP"
	type        = string
	default     = "0.0.0.0/0"
}

variable "enable_https" {
	description = "Activer la règle HTTPS (443)"
	type        = bool
	default     = false
}