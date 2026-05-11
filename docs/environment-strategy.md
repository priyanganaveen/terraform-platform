# Environment Strategy

This project uses one folder per environment:

```text
environments/
|-- dev/
|   |-- main.tf
|   `-- terraform.tfvars
|-- qa/
|   |-- main.tf
|   `-- terraform.tfvars
`-- prod/
    |-- main.tf
    `-- terraform.tfvars
```

## Why This Works Well With GitHub + Terraform Cloud

Terraform Cloud VCS runs use a working directory.

Set each workspace like this:

| Environment | Terraform Cloud Workspace | Working Directory |
| --- | --- | --- |
| Dev | `foundation-dev` | `environments/dev` |
| QA | `foundation-qa` | `environments/qa` |
| Prod | `foundation-prod` | `environments/prod` |

Terraform Cloud automatically reads the `terraform.tfvars` file from that folder.

State locking is handled by Terraform Cloud for every workspace, so two applies cannot safely modify the same environment at the same time.

## Variable Differences

| Variable | Dev | QA | Prod |
| --- | --- | --- | --- |
| `environment` | `dev` | `qa` | `prod` |
| `vpc_cidr` | `10.10.0.0/16` | `10.20.0.0/16` | `10.30.0.0/16` |
| `enable_nat_gateway` | `false` | `false` | `true` |
| `ec2_instance_type` | `t3.micro` | `t3.small` | `t3.medium` |
| `monthly_budget_limit_usd` | `5` | `15` | `50` |
| `cost_center` | `learning` | `testing` | `production` |

## Local Commands

Dev:

```powershell
cd c:\Users\priya\Desktop\terraform_platform\environments\dev
terraform init -reconfigure
terraform plan
```

QA:

```powershell
cd c:\Users\priya\Desktop\terraform_platform\environments\qa
terraform init -reconfigure
terraform plan
```

Prod:

```powershell
cd c:\Users\priya\Desktop\terraform_platform\environments\prod
terraform init -reconfigure
terraform plan
```
