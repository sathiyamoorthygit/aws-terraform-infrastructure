
# AWS Terraform Infrastructure Architecture

## Project Overview

Automated AWS infrastructure provisioning using Terraform,
reusable modules, S3 remote state, native state locking,
GitHub Actions CI/CD and AWS OIDC authentication.

## Architecture Diagram

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]

    B --> C[GitHub Actions CI]
    B --> D[Manual CD Workflow]

    C --> E[Terraform Format and Validate]
    E --> F[AWS OIDC Plan Role]
    F --> G[Terraform Plan]

    D --> H[AWS OIDC Apply Role]
    H --> I[Terraform Plan and Apply]

    G --> J[Amazon S3 Remote State]
    I --> J
    J --- K[S3 State Locking]

    I --> L[Networking Module]
    I --> M[Security Module]

    subgraph AWS["AWS Mumbai - ap-south-1"]
        subgraph VPC["VPC - 10.0.0.0/16"]

            IGW[Internet Gateway]
            RT1[Public Route Table]
            RT2[Private Route Table]

            IGW --- RT1

            subgraph AZ1["ap-south-1a"]
                P1[Public Subnet - 10.0.1.0/24]
                S1[Private Subnet - 10.0.3.0/24]
            end

            subgraph AZ2["ap-south-1b"]
                P2[Public Subnet - 10.0.2.0/24]
                S2[Private Subnet - 10.0.4.0/24]
            end

            RT1 --- P1
            RT1 --- P2
            RT2 --- S1
            RT2 --- S2

            SG[Web Security Group]
        end
    end

    L --> VPC
    M --> SG
```

## Environment Configuration

| Environment | VPC CIDR | Status |
|---|---|---|
| Development | 10.0.0.0/16 | Deployed and tested |
| Staging | 10.1.0.0/16 | Configuration only |
| Production | 10.2.0.0/16 | Configuration only |

## Security Features

- AWS OIDC authentication
- Separate IAM roles for Plan and Apply
- Main branch deployment restriction
- S3 remote state encryption
- Native S3 state locking
- Public and private subnet separation
- Manually triggered deployment

## Cost Optimization

- No NAT Gateway
- No EC2 instances
- No Elastic IP addresses
- Only the development environment is deployed
