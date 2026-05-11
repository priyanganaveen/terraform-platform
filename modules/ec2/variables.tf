variable "name_prefix" {
  description = "Prefix used for naming resources."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where EC2 security group is created."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where EC2 instance is launched."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
}

variable "iam_instance_profile" {
  description = "IAM instance profile name."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to connect by SSH. Use an empty string for SSM-only access."
  type        = string
  default     = ""
}

variable "associate_public_ip_address" {
  description = "Associate a public IP address with the instance."
  type        = bool
  default     = true
}

variable "detailed_monitoring" {
  description = "Enable detailed EC2 monitoring."
  type        = bool
  default     = false
}

variable "root_volume_size" {
  description = "Encrypted gp3 root volume size in GiB."
  type        = number
  default     = 20
}

variable "tags" {
  description = "Mandatory common tags."
  type        = map(string)
}
