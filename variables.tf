variable "resource_group_name" {
  description = "Nom du resource group"
  type        = string
  default     = "rg-terraform-lab"
}

variable "location" {
  description = "Localisation du resource group"
  type        = string
  default     = "westus"
}

variable "vnet_name" {
  description = "Nom du VNet"
  type        = string
  default     = "vnet-terraform-lab"
}

variable "subnet_name" {
  description = "Nom du subnet"
  type        = string
  default     = "snet-default"
}

variable "vm_name" {
  description = "Nom de la VM"
  type        = string
  default     = "vm-terraform-lab"
}

variable "admin_username" {
  description = "Nom de l'administrateur"
  type        = string
  default     = "azureuser"
}

variable "nsg_name" {
  description = "Nom du NSG"
  type        = string
  default     = "nsg-terraform-lab"
}

variable "nic_name" {
  description = "Nom du NIC"
  type        = string
  default     = "nic-terraform-lab"
}

variable "bastion_subnet_name" {
  description = "Nom du subnet Bastion"
  type        = string
  default     = "AzureBastionSubnet"
}

variable "pip_bastion_name" {
  description = "Nom de l'ip publique"
  type        = string
  default     = "pip-bastion-lab"
}

variable "dns_name" {
  description = "Nom du Bastion"
  type = string
  default = "bastion-terraform-lab"
}