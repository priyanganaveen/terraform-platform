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
|   `-- s3-iam-stack.yaml
|-- scripts/
|   `-- cloudformation-demo.ps1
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

This project is designed to run from Terraform Cloud using version control.

Create each Terraform Cloud workspace manually, connect it to the same GitHub repository, and set a different working directory for each environment:

| Workspace | Working Directory |
| --- | --- |
| `foundation-dev` | `environments/dev` |
| `foundation-qa` | `environments/qa` |
| `foundation-prod` | `environments/prod` |

Because each environment folder has its own `terraform.tfvars`, Terraform Cloud automatically loads the correct values for that workspace.

Recommended workspace settings:

- Execution mode: `Remote`
- Version control: connect to this GitHub repository
- Working directory: set to the correct environment folder
- Auto apply: keep disabled for safer review unless you intentionally want automatic applies

Before applying, update each `terraform.tfvars` file:

- Replace `allowed_ssh_cidr` with your real public IP in `/32` format, or set it to `""` if you plan to use SSM only.
- Set `budget_alert_email` when you are ready to create AWS Budget email alerts.
- Keep `enable_nat_gateway = false` for dev unless you specifically need private subnet internet access.

## Deployment Workflow

This repository does not require running `terraform plan` or `terraform apply` from the local CLI for normal deployment.

Use this workflow instead:

1. Edit the Terraform files locally.
2. Commit the changes to Git.
3. Push the changes to GitHub.
4. Terraform Cloud detects the GitHub change.
5. Terraform Cloud starts a run for the connected workspace.
6. Review the plan in Terraform Cloud.
7. Click **Confirm & Apply** in Terraform Cloud when the plan looks correct.

Example Git workflow:

```powershell
git status
git add .
git commit -m "Update Terraform platform"
git push
```

After the push, open Terraform Cloud and review the run in the matching workspace.

## Key Differences

| Setting | Dev | QA | Prod |
| --- | --- | --- | --- |
| VPC CIDR | `10.10.0.0/16` | `10.20.0.0/16` | `10.30.0.0/16` |
| EC2 Type | `t3.micro` | `t3.small` | `t3.small` |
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

More CloudFormation steps are documented in `docs/cloudformation.md`.

## Cleanup

Destroy environments from Terraform Cloud, not from the local CLI.

Open the correct workspace, choose the destroy option, review the destroy plan, and confirm only when you are sure you want to delete that environment's AWS resources.
