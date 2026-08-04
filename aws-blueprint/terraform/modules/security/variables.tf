variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "my_ip" {
  type        = string
  description = "Your local public IP address with /32 mask for SSH/admin access"
}

variable "public_subnet_cidr" {
  type        = string
  description = "Public subnet CIDR block"
}

variable "private_subnet_cidr" {
  type        = string
  description = "Private subnet CIDR block"
}

variable "environment" {
  type        = string
  default     = "dev"
}
