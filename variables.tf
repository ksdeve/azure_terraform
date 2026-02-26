variable "tags" {
  type = map(string)
  default = {
    env     = "dev"
    project = "exercice-infra"
    owner   = "vinek"
  }
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "subnet_address_prefix" {
  type    = list(string)
  default = ["10.0.1.0/24"]
}

variable "location" {
  type    = string
  default = "France Central"
}

variable "size_vm" {
  type    = string
  default = "Standard_D2s_v3"
}

variable "disk_type" {
  type    = string
  default = "Standard_LRS"
}

variable "admin_username" {
  description = "Utilisateur admin de la VM"
  type        = string
  default     = "vinek"
}


variable "ssh_key" {
  type    = string
  default = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCXQ/PVnuPf5s4h7MlgvBKlbzs3JinRymT1hiP20v09A4YzVVke5F2jAYVkIDlpFqqHUNq0EsvogxrgckTBNirQvJAvGbX8HmYxJV3OKRG5W19Qx41ikrgfXSwvUx64VbDZF3uknwOKJHiZ7HY3kVHVmAZIbO2WzAjKZFx2YPX+/CieiQetdFraDFQ0AMYr4u180XN7fKdYu1Q8z1CYtrXNo+eMxTRR1VgHaSuWZHBuceR21HqWeBeeD0LcMsEgKr6ZeIWjQptfG89bJc4VnOZwhkhPpo4ggWQ3WHr8JsvRYHJDrXJJra5oLkctE7mHVTaD5FFNoMvLCNj/zadfSZi0jqKz74ju69BcIYwKSxJTazDtBU4J9H6CdBwCXD1Jl0VX0f4aJy3P2jeSJmk31N1PCANXLkg9AqYOz9dyINJnl5cVYxKMdvFrh6lbV0dr7cuu/m5axDKKFbkdQ7T6KemCsS3EOVQgzxuq5JkkiOGKOa5AxJ0mIecTBwuWBR+aOzW7p7x5tv1GUj1oZDyTMugKPrge5uKQukU6MWTag6JXYT7nI/pbwW0kOeyWGcgAjxpn+cTEg2tsrhHOdCuWZQhfroagXbwR2i+BhksbGQnzaF0ZT8+Tv7C3Nrh7LF2b+CAz4albP8tYyWRoOkx7vtdZJ8Ygm9iOlNOypJdjKs+OJQ== salmon.Kevin.pro@gmail.com"
}