output "linux_sg_id" {
  value = aws_security_group.linux_public_sg.id
}

output "windows_sg_id" {
  value = aws_security_group.windows_private_sg.id
}
