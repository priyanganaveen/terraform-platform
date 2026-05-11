# Terraform Platform - Project 1

Beginner-friendly AWS foundation platform focused on cost optimization, repeatable Infrastructure as Code, CLI operations, and billing visibility.

This repository is the baseline for later projects. Terraform is the primary IaC tool, Terraform Cloud stores and locks remote state, AWS CLI/CloudShell is used for operations, and CloudFormation is included only as a small comparison demo.

## Folder Structure

```text
terraform_platform/
|-- environments/
|   |-- dev/
|   |   |-- main.tf
|   |   `-- terraform.tfvars
|   |-- qa/
|   |   |-- main.tf
|   |   `-- terraform.tfvars
|   `-- prod/
|       |-- main.tf
|       `-- terraform.tfvars
|-- modules/
|   |-- vpc/
|   |-- ec2/
|   |-- s3/
|   |-- iam/
|   `-- cost_governance/
|-- cloudformation/
|-- scripts/
`-- docs/
```

## What It Builds

- Multi-AZ VPC with public and private subnets
- Optional NAT Gateway controlled per environment
- EC2 instance with encrypted gp3 root volume and IMDSv2
- IAM role and instance profile for SSM access
- S3 bucket with public access blocked, encryption, versioning, and lifecycle rules
- Optional AWS Budget alerts filtered by the `Environment` cost allocation tag
- CloudFormation demo stack with one S3 bucket and one IAM role

## Standards

Resource names follow:

```text
<project>-<environment>-<service>
```

Mandatory tags:

- `Project`
- `Environment`
- `Owner`
- `CostCenter`

## Terraform Cloud Setup

Connect each Terraform Cloud workspace to the same GitHub repository, but use a different working directory:

| Workspace | Working Directory |
| --- | --- |
| `foundation-dev` | `environments/dev` |
| `foundation-qa` | `environments/qa` |
| `foundation-prod` | `environments/prod` |

Because each folder has its own `terraform.tfvars`, Terraform Cloud can automatically load the correct values.

Before applying, update each `terraform.tfvars` file:

- Replace `allowed_ssh_cidr` with your real public IP in `/32` format, or set it to `""` if you plan to use SSM only.
- Set `budget_alert_email` when you are ready to create AWS Budget email alerts.
- Keep `enable_nat_gateway = false` for dev unless you specifically need private subnet internet access.

## Run With Terraform CLI

Dev:

```powershell
cd environments/dev
terraform init -reconfigure
terraform plan
terraform apply
```

QA:

```powershell
cd environments/qa
terraform init -reconfigure
terraform plan
terraform apply
```

Prod:

```powershell
cd environments/prod
terraform init -reconfigure
terraform plan
terraform apply
```

## Key Differences

| Setting | Dev | QA | Prod |
| --- | --- | --- | --- |
| VPC CIDR | `10.10.0.0/16` | `10.20.0.0/16` | `10.30.0.0/16` |
| EC2 Type | `t3.micro` | `t3.small` | `t3.medium` |
| NAT Gateway | Disabled | Disabled | Enabled |
| Monthly Budget | 5 USD | 15 USD | 50 USD |
| Cost Center | `learning` | `testing` | `production` |

## CLI Operations

```powershell
.\scripts\aws-cli-operations.ps1 -Region ap-south-1 -Project foundation -Environment dev
```

CloudFormation comparison demo:

```powershell
.\scripts\cloudformation-demo.ps1 -Region ap-south-1 -StackName foundation-dev-cfn-demo
```

## Cleanup

Destroy the environment from its own folder:

```powershell
cd environments/dev
terraform destroy
```
