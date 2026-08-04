variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "Base CIDR block for custom VPC"
}

variable "public_subnet_cidr" {
  type        = string
  default     = "10.0.1.0/24"
  description = "Public subnet CIDR block"
}

variable "private_subnet_cidr" {
  type        = string
  default     = "10.0.2.0/24"
  description = "Private subnet CIDR block"
}

variable "availability_zone" {
  type        = string
  description = "Availability Zone for resources"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Environment identifier"
}
