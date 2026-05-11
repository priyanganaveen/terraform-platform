variable "name_prefix" {
  description = "Prefix used for naming billing resources."
  type        = string
}

variable "monthly_budget_limit_usd" {
  description = "Monthly budget limit in USD. Set to 0 to skip budget creation."
  type        = number
  default     = 0
}

variable "budget_alert_email" {
  description = "Email address that receives AWS Budget alerts. Leave empty to skip budget creation."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Mandatory common tags used by this environment."
  type        = map(string)
}
