variable "name_prefix" {
  description = "Prefix used for naming resources."
  type        = string
}

variable "tags" {
  description = "Mandatory common tags."
  type        = map(string)
}

variable "transition_to_standard_ia_days" {
  description = "Days before transitioning objects to Standard-IA."
  type        = number
  default     = 30
}

variable "noncurrent_version_expiration_days" {
  description = "Days before expiring noncurrent object versions."
  type        = number
  default     = 30
}

variable "expiration_days" {
  description = "Days before expiring current objects."
  type        = number
  default     = 365
}
