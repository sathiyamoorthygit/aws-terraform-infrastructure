# AWS Infrastructure Provisioning Using Terraform

![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900)
![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF)
![Security](https://img.shields.io/badge/Authentication-OIDC-green)

## Project Overview

This project demonstrates automated AWS infrastructure
provisioning using Terraform and GitHub Actions CI/CD.

The infrastructure is designed with reusable Terraform
modules, secure networking, centralized remote state
management, and environment-specific configurations.

GitHub Actions integrates with AWS using OpenID Connect
(OIDC), eliminating the need to store permanent AWS
access keys in GitHub.

## Project Objectives

- Automate AWS infrastructure provisioning using IaC.
- Build reusable and maintainable Terraform modules.
- Design a network across two Availability Zones.
- Implement secure remote state management.
- Configure separate development, staging and production environments.
- Automate Terraform validation and planning.
- Implement manually triggered infrastructure deployment.
- Follow AWS security and cost optimization practices.

## Architecture Diagram

View the complete architecture diagram:

[Architecture Documentation](docs/architecture.md)

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Amazon VPC | Network isolation |
| Amazon S3 | Remote state storage |
| AWS IAM | Access management |
| AWS STS | Temporary credentials |
| OIDC | Secure GitHub authentication |
| GitHub Actions | CI/CD automation |
| Git | Version control |
| Mermaid | Architecture visualization |

## AWS Infrastructure

The development infrastructure consists of 15
Terraform-managed resources.

| Resource | Quantity |
|---|---:|
| Virtual Private Cloud | 1 |
| Public Subnets | 2 |
| Private Subnets | 2 |
| Internet Gateway | 1 |
| Custom Route Tables | 2 |
| Route Table Associations | 4 |
| Security Group | 1 |
| Security Group Rules | 2 |
| Total | 15 |

AWS Region: ap-south-1 (Mumbai)

## Network Configuration

| Component | CIDR Block | Availability Zone |
|---|---|---|
| VPC | 10.0.0.0/16 | Multi-AZ |
| Public Subnet 1 | 10.0.1.0/24 | ap-south-1a |
| Public Subnet 2 | 10.0.2.0/24 | ap-south-1b |
| Private Subnet 1 | 10.0.3.0/24 | ap-south-1a |
| Private Subnet 2 | 10.0.4.0/24 | ap-south-1b |

Public subnets have a default route through the
Internet Gateway.

Private subnets use local VPC routing without
a NAT Gateway.

## Project Structure

```text
aws-terraform-infrastructure/
├── .github/
│   └── workflows/
│       ├── terraform-ci.yml
│       └── terraform-apply.yml
├── backends/
│   ├── dev.hcl
│   ├── staging.hcl
│   └── prod.hcl
├── environments/
│   ├── dev.tfvars
│   ├── staging.tfvars
│   └── prod.tfvars
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── security/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── docs/
│   └── architecture.md
├── backend.tf
├── main.tf
├── moved.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── versions.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Reusable Terraform Modules

### Networking Module

Responsible for provisioning:

- Virtual Private Cloud
- Public and private subnets
- Internet Gateway
- Route tables
- Route table associations

### Security Module

Responsible for provisioning:

- Web security group
- HTTP inbound rule
- Outbound traffic rule

The security group is prepared for future web workloads.
No web servers are deployed in this project.

## Multi-Environment Configuration

| Environment | VPC CIDR | Status |
|---|---|---|
| Development | 10.0.0.0/16 | Deployed and tested |
| Staging | 10.1.0.0/16 | Configuration only |
| Production | 10.2.0.0/16 | Configuration only |

Each environment has its own variable file and
backend configuration.

Only the development environment has been deployed
and tested.

## Remote State Management

Terraform state is stored in Amazon S3.

Features include:

- Centralized state storage
- S3 server-side encryption
- Native S3 state locking
- Separate state paths for each environment
- Restricted IAM access
- Public access blocked

Native S3 locking prevents concurrent Terraform
operations from modifying the same state.

## CI/CD Pipeline

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[Continuous Integration]
    C --> D[Terraform Format Check]
    D --> E[Terraform Validate]
    E --> F[AWS OIDC Authentication]
    F --> G[Terraform Plan]

    B --> H[Manual Deployment Trigger]
    H --> I[Deployment Confirmation]
    I --> J[AWS OIDC Apply Role]
    J --> K[Terraform Plan]
    K --> L[Terraform Apply]
    L --> M[AWS Infrastructure]
```

### Continuous Integration - CI

The CI workflow performs:

1. Repository checkout
2. Terraform installation
3. Terraform formatting checks
4. Terraform configuration validation
5. AWS authentication using OIDC
6. Remote backend initialization
7. Terraform planning

### Continuous Delivery - CD

The deployment workflow is triggered manually
through GitHub Actions.

Deployment requires:

- Selection of the main branch
- Confirmation input: DEPLOY-DEV
- Authentication using a separate AWS IAM apply role

The workflow generates a Terraform plan and applies
the saved plan.

Manual confirmation is used instead of automatic
deployment on every commit.

## Security Best Practices

- OIDC-based AWS authentication
- Temporary AWS credentials
- Separate IAM roles for Plan and Apply
- Custom IAM permission policies
- Main branch deployment restriction
- Encrypted Terraform remote state
- S3 public access blocked
- Native Terraform state locking
- Public and private subnet separation
- Sensitive Terraform files excluded from Git

## Prerequisites

- AWS account
- AWS CLI
- Terraform
- Git
- GitHub account
- Configured AWS IAM permissions
- Existing S3 backend bucket
- GitHub OIDC identity provider and IAM roles

## Local Deployment

Review and configure the backend settings for your
own AWS account before running these commands.

### Clone Repository

```bash
git clone https://github.com/sathiyamoorthygit/aws-terraform-infrastructure.git
cd aws-terraform-infrastructure
```

### Initialize Terraform

```bash
terraform init -backend-config=backends/dev.hcl
```

### Format Configuration

```bash
terraform fmt -recursive
```

### Validate Configuration

```bash
terraform validate
```

### Generate Execution Plan

```bash
terraform plan "-var-file=environments/dev.tfvars" "-out=dev.tfplan"
```

Review the execution plan before proceeding.

### Deploy Infrastructure

```bash
terraform apply dev.tfplan
```

### View Terraform Outputs

```bash
terraform output
```

### List Managed Resources

```bash
terraform state list
```

## Cost Optimization

This project minimizes AWS infrastructure costs by:

- Avoiding NAT Gateways
- Avoiding EC2 instances
- Avoiding Elastic IP addresses
- Deploying only the development environment
- Using native S3 state locking instead of DynamoDB

S3 storage, API requests and GitHub Actions usage
may incur charges depending on account allowances.

## Infrastructure Cleanup

To avoid unnecessary charges, review a destruction
plan before removing the development infrastructure.

```bash
terraform plan -destroy "-var-file=environments/dev.tfvars" "-out=destroy.tfplan"
```

After verifying the resources selected for deletion:

```bash
terraform apply destroy.tfplan
```

The manually created S3 backend and IAM resources
require separate cleanup.

## Project Results

- Successfully provisioned 15 AWS networking
  and security resources.
- Implemented reusable Terraform modules.
- Configured remote state and native state locking.
- Prepared three environment configurations.
- Successfully executed GitHub Actions CI workflow.
- Successfully authenticated GitHub Actions with AWS OIDC.
- Successfully executed the manual CD workflow.
- Verified a Terraform plan with no infrastructure drift.

## Key Learnings

- Infrastructure as Code
- AWS networking and subnet design
- Terraform modules and variables
- Terraform state management
- AWS IAM roles and policies
- OpenID Connect authentication
- CI/CD pipeline implementation
- Infrastructure troubleshooting
- Cloud security and cost optimization

## Future Enhancements

- Automated infrastructure security scanning
- Terraform policy enforcement
- Independent deployment approval gates
- Infrastructure drift detection
- EC2 and application deployment modules
- Monitoring and alerting integration

## Author

**Sathiyamoorthy M**

AWS Certified Cloud Practitioner

Cloud | DevOps | Infrastructure as Code

GitHub: https://github.com/sathiyamoorthygit