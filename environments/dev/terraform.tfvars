
aws_region  = "ap-south-1"
project     = "foundation"
environment = "dev"
owner       = "priya"
cost_center = "learning"

vpc_cidr           = "10.10.0.0/16"
enable_nat_gateway = false
ec2_instance_type  = "t3.micro"

allowed_ssh_cidr = "203.0.113.10/32"

monthly_budget_limit_usd = 5

# Add your email to create AWS Budget alerts, for example "you@example.com".
# Leave empty while practicing terraform plan.
budget_alert_email = ""
