output "linux_public_ip" {
  value = aws_instance.linux_node.public_ip
}

output "linux_private_ip" {
  value = aws_instance.linux_node.private_ip
}

output "windows_private_ip" {
  value = aws_instance.windows_node.private_ip
}

output "windows_instance_id" {
  value = aws_instance.windows_node.id
}
