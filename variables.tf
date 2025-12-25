variable "location" {
  type        = string
  description = "Azure region to deploy resources into"
  default     = "West Europe"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
  default     = "rg-terraform-hw"
}

variable "subscription_id" {
  type        = string
  description = "Azure subscription id"
}

variable "vnet_name" {
  type        = string
  description = "Virtual network name"
  default     = "vnet-haim"
}

variable "vnet_cidr" {
  type        = string
  description = "VNet address space"
  default     = "10.0.0.0/16"
}

variable "public_subnet_name" {
  type        = string
  description = "Public subnet name"
  default     = "subnet-public"
}

variable "public_subnet_cidr" {
  type        = string
  description = "Public subnet CIDR"
  default     = "10.0.1.0/24"
}

variable "private_subnet_name" {
  type        = string
  description = "Private subnet name"
  default     = "subnet-private"
}

variable "private_subnet_cidr" {
  type        = string
  description = "Private subnet CIDR"
  default     = "10.0.2.0/24"
}

variable "public_nsg_name" {
  type        = string
  description = "NSG name for public subnet"
  default     = "nsg-public"
}

variable "private_nsg_name" {
  type        = string
  description = "NSG name for private subnet"
  default     = "nsg-private"
}

variable "admin_username" {
  type        = string
  description = "Admin username for both VMs"
  default     = "azureuser"
}

variable "public_vm_name" {
  type        = string
  description = "Public VM name"
  default     = "vm-public"
}

variable "private_vm_name" {
  type        = string
  description = "Private VM name"
  default     = "vm-private"
}

variable "vm_size" {
  type        = string
  description = "VM size"
  default     = "Standard_B1s"
}

variable "ssh_public_key_path" {
  type        = string
  description = "Path to your public SSH key on the local machine"
  default     = "/home/haim/.ssh/id_ed25519.pub"
}
