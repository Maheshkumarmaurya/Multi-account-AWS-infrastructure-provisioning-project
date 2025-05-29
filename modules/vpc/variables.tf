variable "name_prefix" {
  description = "Prefix for naming resources"
  type        = string
}

variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
}

variable "private_subnet_count" {
  description = "Number of private subnets"
  type        = number
}

variable "public_subnet_count" {
  description = "Number of public subnets"
  type        = number
   default = 1
}
