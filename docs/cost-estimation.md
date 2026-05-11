# Cost Estimation

This is a beginner estimate. Always confirm prices with the AWS Pricing Calculator because pricing changes by region and time.

## Dev Defaults

| Service | Setting | Cost Note |
| --- | --- | --- |
| VPC | No direct charge | Subnets, route tables, and IGW do not usually have hourly charges |
| NAT Gateway | Disabled | Saves cost because NAT Gateway has hourly and data processing charges |
| EC2 | `t3.micro` | Low-cost instance, often Free Tier eligible depending on account |
| S3 | Versioning enabled | Storage cost grows as object versions grow |
| IAM | Role and profile | No direct IAM charge |
| AWS Budget | 5 USD alert threshold | No extra charge for basic budget alerts in most accounts |

## High-Cost Drivers

- NAT Gateway
- EC2 instance size and uptime
- EBS volume size
- S3 storage growth from versioning
- Data transfer out to the internet

## Beginner Cost Controls

- Keep `enable_nat_gateway = false` in dev unless needed.
- Stop or destroy EC2 when not using it.
- Use S3 lifecycle rules to expire old versions.
- Review Cost Explorer weekly.
- Create AWS Budget alerts for monthly spend.

## Recommended Budget

This project includes starter monthly budget limits:

| Environment | Suggested Monthly Budget |
| --- | --- |
| Dev | 5 USD |
| QA | 15 USD |
| Prod | 50 USD |

Create one alert at 80 percent actual spend and another at 100 percent forecasted spend. In Terraform, set `budget_alert_email` in the target environment before applying.

## Pricing Calculator Checklist

- Region: `ap-south-1` by default
- EC2 instance type and expected hours per month
- EBS gp3 root volume size
- NAT Gateway hours and data processing, especially in prod
- S3 storage, object versions, lifecycle transitions, and retrieval
- Internet data transfer out
