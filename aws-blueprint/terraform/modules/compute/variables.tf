variable "public_subnet_id" {
  type        = string
  description = "Subnet ID for Public Linux Node"
}

variable "private_subnet_id" {
  type        = string
  description = "Subnet ID for Private Windows Node"
}

variable "linux_sg_id" {
  type        = string
  description = "Security Group ID for Linux Node"
}

variable "windows_sg_id" {
  type        = string
  description = "Security Group ID for Windows Node"
}

variable "key_name" {
  type        = string
  description = "AWS EC2 Key Pair name for SSH/RDP Password decryption"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Free-tier compliant EC2 instance type"
}

variable "environment" {
  type        = string
  default     = "dev"
}
