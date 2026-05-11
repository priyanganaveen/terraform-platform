aws_region  = "ap-south-1"
project     = "foundation"
environment = "qa"
owner       = "priya"
cost_center = "testing"

vpc_cidr           = "10.20.0.0/16"
enable_nat_gateway = false
ec2_instance_type  = "t3.small"

# Replace this with your real public IP /32 before applying.
allowed_ssh_cidr = "203.0.113.10/32"

monthly_budget_limit_usd = 15

# Add your email to create AWS Budget alerts, for example "you@example.com".
# Leave empty while practicing terraform plan.
budget_alert_email = ""
