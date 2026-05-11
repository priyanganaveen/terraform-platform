variable "name_prefix" {
  description = "Prefix used for naming resources."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Optional explicit CIDR blocks for public subnets."
  type        = list(string)
  default     = []
}

variable "private_subnet_cidrs" {
  description = "Optional explicit CIDR blocks for private subnets."
  type        = list(string)
  default     = []
}

variable "enable_nat_gateway" {
  description = "Create a NAT Gateway for private subnet outbound internet access."
  type        = bool
  default     = false
}

variable "single_nat_gateway" {
  description = "Use one shared NAT gateway instead of one per private subnet/AZ."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Mandatory common tags."
  type        = map(string)
}
