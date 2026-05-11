# Architecture

## Control Plane

- Terraform CLI creates and updates infrastructure.
- Terraform Cloud stores remote state and enforces state locking.
- AWS CLI or CloudShell handles day-to-day checks and audits.

## AWS Resources

```mermaid
flowchart TB
  user[Admin via Terraform CLI / CloudShell]
  tfc[Terraform Cloud Remote State + Locking]
  aws[AWS Account]
  vpc[VPC across 2 AZs]
  pub1[Public Subnet AZ1]
  pub2[Public Subnet AZ2]
  priv1[Private Subnet AZ1]
  priv2[Private Subnet AZ2]
  igw[Internet Gateway]
  nat[Optional NAT Gateway]
  ec2[EC2 Instance]
  iam[IAM Role + Instance Profile]
  s3[S3 Bucket with encryption + lifecycle]
  budget[AWS Budget Alerts]

  user --> tfc --> aws --> vpc
  vpc --> pub1
  vpc --> pub2
  vpc --> priv1
  vpc --> priv2
  pub1 --> igw
  pub1 --> ec2
  ec2 --> iam
  priv1 -. outbound when enabled .-> nat
  aws --> s3
  aws --> budget
```

## Environment Plan

| Environment | Purpose | Cost Setting |
| --- | --- | --- |
| Dev | Learning and testing | Small EC2, NAT disabled, 5 USD budget |
| QA | Production-like testing | Larger EC2, NAT disabled by default, 15 USD budget |
| Prod | Hardened workloads | NAT enabled, stricter values, 50 USD budget |

## Terraform vs CloudFormation

| Area | Terraform | CloudFormation |
| --- | --- | --- |
| Main use | Multi-service IaC | AWS-native stack demos |
| State | Terraform state | AWS manages stack state |
| Locking | Terraform Cloud or backend | AWS stack operation lock |
| Project choice | Primary | Secondary, controlled use |
