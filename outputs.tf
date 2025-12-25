output "resource_group_name" {
  value = data.azurerm_resource_group.rg.name
}

output "location" {
  value = data.azurerm_resource_group.rg.location
}

output "vnet_id" {
  value       = azurerm_virtual_network.vnet.id
  description = "VNet resource id"
}

output "public_subnet_id" {
  value       = azurerm_subnet.public.id
  description = "Public subnet id"
}

output "private_subnet_id" {
  value       = azurerm_subnet.private.id
  description = "Private subnet id"
}

output "public_vm_public_ip" {
  value       = azurerm_public_ip.public_vm_pip.ip_address
  description = "Public VM public IP address"
}

output "private_vm_private_ip" {
  value       = azurerm_network_interface.private_vm_nic.private_ip_address
  description = "Private VM private IP address"
}
