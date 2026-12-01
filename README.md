# AWS Infrastructure Lab

A hands-on AWS infrastructure project focused on cloud networking, Infrastructure as Code (IaC), automation, and CI/CD using Terraform and GitHub Actions.

The goal of this project is to build and manage AWS infrastructure through reusable Terraform configurations while implementing automated validation, security scanning, and deployment planning.

## Architecture

The project is designed around a custom AWS VPC with public and private subnets distributed across two Availability Zones.

```mermaid
flowchart TB
    Internet((Internet))
    IGW[Internet Gateway]

    subgraph AWS["AWS Cloud - us-east-1"]
        subgraph VPC["VPC - 10.0.0.0/16"]
            subgraph AZ1["Availability Zone 1"]
                PUB1["Public Subnet 1<br/>10.0.1.0/24"]
                PRIV1["Private Subnet 1<br/>10.0.11.0/24"]
            end

            subgraph AZ2["Availability Zone 2"]
                PUB2["Public Subnet 2<br/>10.0.2.0/24"]
                PRIV2["Private Subnet 2<br/>10.0.12.0/24"]
            end

            EC2["EC2 Web Server<br/>Amazon Linux / Nginx"]
            SG["Web Security Group"]
            RT["Public and Private Route Tables"]
        end
    end

    Internet --> IGW
    IGW --> PUB1
    IGW --> PUB2
    PUB1 --> EC2
    SG -.-> EC2
    RT -.-> PUB1
    RT -.-> PUB2
    RT -.-> PRIV1
    RT -.-> PRIV2
```

*Architecture represents the intended infrastructure design. AWS resources are currently destroyed and are not actively running.*

## AWS Infrastructure

### Networking

Infrastructure is defined using Terraform and organized into separate networking, security, and compute configurations.

| Component | Configuration |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Private Subnet 1 | 10.0.11.0/24 |
| Private Subnet 2 | 10.0.12.0/24 |
| Availability Zones | us-east-1a, us-east-1b |
| Internet Gateway | Public internet connectivity |
| Route Tables | Separate public and private routing |
| Security Groups | HTTP and HTTPS ingress rules |
| Network ACLs | Subnet-level traffic filtering |

### Compute

The compute configuration provisions an EC2 web server using:

- Amazon Linux 2023
- t3.micro instance type
- Nginx web server
- Automated installation through EC2 user data
- Terraform-managed security group association

The web server hosts a basic landing page confirming successful deployment.

*Compute resources are currently not deployed.*

## Technologies Used

- **AWS:** VPC, EC2, Subnets, Internet Gateway, Route Tables, Security Groups, Network ACLs, IAM
- **Terraform:** Infrastructure as Code
- **GitHub:** Source control and version management
- **GitHub Actions:** Automated CI/CD workflow
- **AWS IAM OIDC:** Secure GitHub Actions authentication without permanent AWS access keys
- **Checkov:** Automated Terraform security scanning
- **Linux:** Amazon Linux 2023 and Bash

## Repository Structure

```text
aws-infrastructure-lab/
│
├── Terraform/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── ...
│   │
│   ├── security/
│   │   └── ...
│   │
│   └── compute/
│       ├── main.tf
│       └── ...
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── .gitignore
└── README.md
```

## CI/CD Pipeline

GitHub Actions automatically runs Terraform checks whenever changes are pushed to the `main` branch or a pull request targets `main`.

The workflow includes:

1. **Repository Checkout** – Retrieves the latest repository code.
2. **AWS Authentication** – Uses GitHub OIDC to securely assume an AWS IAM role.
3. **Terraform Formatting** – Checks Terraform formatting using `terraform fmt`.
4. **Security Scanning** – Uses Checkov to identify infrastructure security misconfigurations.
5. **Terraform Initialization** – Initializes the networking and compute configurations.
6. **Terraform Validation** – Checks Terraform configuration syntax and consistency.
7. **Terraform Plan** – Generates proposed infrastructure changes without deploying resources.

### AWS Authentication with OIDC

GitHub Actions authenticates with AWS through an IAM role configured with an OpenID Connect identity provider.

This eliminates the need to store long-term AWS access keys in GitHub repository secrets.

## Running the Project Locally

### Prerequisites

- AWS account
- AWS CLI
- Terraform
- Git

### Clone the Repository

```bash
git clone https://github.com/GDeiley/aws-infrastructure-lab.git

cd aws-infrastructure-lab
```

### Initialize Networking

```bash
cd Terraform/networking

terraform init
terraform validate
terraform plan
```

### Initialize Compute

```bash
cd ../compute

terraform init
terraform validate
terraform plan
```

**Important:** Review Terraform plans before applying changes. AWS resources may incur charges depending on the services and configurations used. This project is not guaranteed to be entirely free.

## Project Goals

This project was created to gain practical experience with:

- Designing AWS VPC network architectures.
- Understanding public and private subnet configurations.
- Implementing routing and network security.
- Provisioning infrastructure using Terraform.
- Automating infrastructure validation through GitHub Actions.
- Configuring secure AWS authentication using OIDC.
- Integrating automated security scanning into CI/CD workflows.
- Managing infrastructure changes through version control.

## Current Status

- [x] VPC and subnet architecture defined
- [x] Public and private routing configured
- [x] Internet Gateway configured
- [x] Security Groups and Network ACLs configured
- [x] EC2 compute configuration created
- [x] Terraform validation automated
- [x] GitHub Actions workflow configured
- [x] AWS OIDC authentication configured
- [x] Terraform planning automated
- [x] Checkov security scanning integrated
- [x] AWS resources destroyed to avoid ongoing infrastructure costs

## Future Improvements

- Implement remote Terraform state management.
- Expand automated infrastructure security checks.
- Improve network security and access controls.
- Add additional infrastructure monitoring and logging.
- Expand Terraform modules for reusable infrastructure.