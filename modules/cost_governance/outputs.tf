output "budget_name" {
  description = "AWS Budget name. Null when budget creation is disabled."
  value       = try(aws_budgets_budget.monthly_environment[0].name, null)
}
