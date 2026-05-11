# Cost Optimization Recommendations

## Immediate

- Keep dev resources small.
- Disable NAT Gateway in dev.
- Use mandatory tags for every resource.
- Destroy lab infrastructure when finished.
- Enable AWS Budgets.
- Activate `Environment`, `Project`, and `CostCenter` as cost allocation tags in the Billing console.

## Next

- Use Terraform Cloud workspaces for dev, QA, and prod.
- Use separate variable values per environment.
- Add S3 lifecycle rules based on real retention needs.
- Use SSM Session Manager instead of opening SSH to the internet.
- Add budget alerts by tag once cost allocation tags are active.
- Schedule non-production EC2 stop/start if instances do not need to run all day.

## Production Later

- Use private subnets for application servers.
- Restrict inbound access through load balancers or VPN.
- Use KMS keys where compliance requires customer-managed encryption.
- Add CloudWatch alarms for EC2 and billing signals.
