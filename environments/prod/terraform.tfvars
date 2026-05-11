aws_region  = "ap-south-1"
project     = "foundation"
environment = "prod"
owner       = "priya"
cost_center = "production"

vpc_cidr           = "10.30.0.0/16"
enable_nat_gateway = true
ec2_instance_type  = "t3.medium"

# Replace this with your office/VPN/public IP /32 before applying.
allowed_ssh_cidr = "203.0.113.10/32"

monthly_budget_limit_usd = 50

# Add your email to create AWS Budget alerts, for example "you@example.com".
# Leave empty while practicing terraform plan.
budget_alert_email = ""
