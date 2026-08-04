variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "private_subnet_id" {
  type        = string
  description = "Private Subnet ID to associate Client VPN target network"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR block"
}

variable "client_cidr_block" {
  type        = string
  default     = "10.100.0.0/22"
  description = "Client VPN subnet CIDR (must not overlap with VPC)"
}

variable "environment" {
  type        = string
  default     = "dev"
}
