output "linux_public_ip" {
  description = "Public IP of the Linux Bastion / VPN Node"
  value       = module.compute.linux_public_ip
}

output "linux_private_ip" {
  description = "Private IP of the Linux Node"
  value       = module.compute.linux_private_ip
}

output "windows_private_ip" {
  description = "Private IP of the Windows Server Node"
  value       = module.compute.windows_private_ip
}

output "windows_instance_id" {
  description = "Instance ID of Windows Node (for fetching initial Administrator password)"
  value       = module.compute.windows_instance_id
}

output "private_key_file" {
  description = "Path to the auto-generated private key for SSH/RDP decryption"
  value       = local_sensitive_file.private_key_pem.filename
}

output "client_vpn_endpoint_dns" {
  description = "AWS Client VPN Endpoint DNS Name"
  value       = module.vpn.vpn_endpoint_dns_name
}

