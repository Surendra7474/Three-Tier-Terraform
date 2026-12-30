# AgriConnect — AWS Three-Tier Architecture using Terraform

![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonwebservices&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)
![React](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)

## Overview

AgriConnect is a modular Infrastructure as Code (IaC) project designed to deploy a secure, scalable, and highly available three-tier web application architecture on Amazon Web Services (AWS) using Terraform.

The infrastructure supports a React frontend, Spring Boot backend, and MySQL database, with centralized configuration, reusable Terraform modules, automated dependency management, and multiple layers of security.

The project demonstrates practical AWS infrastructure provisioning and DevOps practices using a modular Terraform architecture.

## Architecture

```mermaid
flowchart TD
    U[Users] --> DNS[Route 53]
    DNS --> CF[CloudFront]
    WAF[AWS WAF - Optional] -.-> CF
    ACM[ACM Certificate] -.-> CF

    CF -->|Frontend Requests| S3[Private S3 Frontend Bucket]
    CF -->|API Requests| ALB[Application Load Balancer]

    subgraph VPC[AgriConnect VPC]
        subgraph PUBLIC[Public Subnets]
            ALB
            B1[Bastion EC2 - AZ 1]
            B2[Bastion EC2 - AZ 2]
        end

        subgraph PRIVATE[Private Application Subnets]
            EC1[Spring Boot EC2 - AZ 1]
            EC2[Spring Boot EC2 - AZ 2]
            ASG[Auto Scaling - Optional]
        end

        subgraph DATA[Private Database Subnets]
            RDS[(RDS MySQL)]
        end

        ALB --> TG[Target Group]
        TG --> EC1
        TG --> EC2
        TG -.-> ASG

        EC1 --> RDS
        EC2 --> RDS

        EICE[EC2 Instance Connect Endpoint]
        EP[S3 Gateway Endpoint]
    end

    EC1 --> EP
    EC2 --> EP
    EP --> ART[Private S3 Backend Artifacts]
```

## Key Features

- Modular Terraform infrastructure with 10 parent modules and 29 nested child modules.
- Three-tier architecture across two Availability Zones.
- Dynamic public and private subnet provisioning using `for_each`.
- Configurable route tables and S3 Gateway Endpoint.
- Private Spring Boot application servers.
- Application Load Balancer with target group health checks.
- Optional Auto Scaling using EC2 Launch Templates.
- Private Amazon RDS MySQL database.
- RDS-managed master credentials through AWS Secrets Manager.
- Private S3 buckets for frontend assets and backend artifacts.
- CloudFront distribution with Origin Access Control (OAC).
- CloudFront Functions for React SPA routing.
- Custom domain integration using Route 53.
- SSL/TLS certificate management using AWS Certificate Manager.
- Optional AWS WAF protection.
- CloudFront origin verification using custom headers.
- IAM-based access with least-privilege permissions.
- Centralized infrastructure configuration through `terraform.tfvars`.

## Technology Stack

| Category | Technology |
|---|---|
| Infrastructure as Code | Terraform |
| Cloud Provider | Amazon Web Services |
| Frontend | React.js |
| Backend | Java, Spring Boot |
| Database | MySQL |
| Compute | Amazon EC2 |
| Scaling | EC2 Auto Scaling, Launch Templates |
| Networking | Amazon VPC |
| Load Balancing | Application Load Balancer |
| Storage | Amazon S3 |
| Content Delivery | Amazon CloudFront |
| DNS | Amazon Route 53 |
| Certificates | AWS Certificate Manager |
| Security | IAM, Security Groups, AWS WAF |
| Secrets Management | AWS Secrets Manager |
| Version Control | Git, GitHub |

## Project Structure

```text
Terraform_Three_Tier_AgriConnect_Deployment/
│
├── main.tf
├── variables.tf
├── terraform.tfvars
├── provider.tf
├── versions.tf
├── outputs.tf
├── .terraform.lock.hcl
├── .gitignore
├── README.md
│
└── modules/
    │
    ├── network/
    │   └── modules/
    │       ├── vpc/
    │       ├── subnet/
    │       ├── internet-gateway/
    │       ├── route-table/
    │       └── vpc-endpoint/
    │
    ├── security/
    │   └── modules/
    │       ├── security-group/
    │       ├── key-pair/
    │       ├── iam/
    │       └── ec2-instance-connect/
    │
    ├── compute/
    │   └── modules/
    │       ├── ec2-instance/
    │       ├── launch-template/
    │       └── auto-scaling/
    │
    ├── database/
    │   └── modules/
    │       ├── db-subnet-group/
    │       └── rds/
    │
    ├── storage/
    │   └── modules/
    │       └── s3/
    │
    ├── load-balancing/
    │   └── modules/
    │       ├── alb/
    │       ├── target-group/
    │       ├── listener/
    │       └── listener-rule/
    │
    ├── content-delivery/
    │   └── modules/
    │       ├── cloudfront/
    │       ├── origin-access-control/
    │       ├── cloudfront-function/
    │       └── bucket-policy/
    │
    ├── dns/
    │   └── modules/
    │       ├── hosted-zone/
    │       └── dns-record/
    │
    ├── certificates/
    │   └── modules/
    │       ├── acm/
    │       └── certificate-validation/
    │
    └── waf/
        └── modules/
            ├── ip-set/
            └── web-acl/
```

Each module contains its own Terraform resource definitions, input variables, and outputs. Parent modules coordinate their respective child modules and expose outputs to the root configuration.

## Terraform Module Overview

| Parent Module | Responsibility |
|---|---|
| Network | VPC, subnets, internet gateway, route tables and VPC endpoints |
| Security | Security groups, IAM, key pairs and private instance connectivity |
| Compute | EC2 instances, Launch Templates and Auto Scaling |
| Database | RDS MySQL and database subnet groups |
| Storage | Private S3 buckets, encryption and versioning |
| Load Balancing | ALB, target groups, listeners and listener rules |
| Content Delivery | CloudFront, OAC, SPA routing and bucket policies |
| DNS | Route 53 hosted zones and DNS records |
| Certificates | ACM certificates and DNS validation |
| WAF | Web ACLs, IP sets and application protection |

## Network Architecture

The infrastructure is distributed across two Availability Zones in the AWS Hyderabad region.

- Region: `ap-south-2`
- VPC CIDR: `10.0.0.0/16`
- Availability Zones: `ap-south-2a`, `ap-south-2b`

| Subnet | CIDR Block | Availability Zone | Purpose |
|---|---|---|---|
| Public 1 | 10.0.1.0/24 | ap-south-2a | ALB and bastion |
| Public 2 | 10.0.2.0/24 | ap-south-2b | ALB and bastion |
| Private 1 | 10.0.3.0/24 | ap-south-2a | Backend application |
| Private 2 | 10.0.4.0/24 | ap-south-2b | Backend application |
| Private 3 | 10.0.5.0/24 | ap-south-2a | Database subnet |
| Private 4 | 10.0.6.0/24 | ap-south-2b | Database subnet |

The public subnets share a public route table, while private subnets use individual route tables. The S3 Gateway Endpoint enables private connectivity to Amazon S3 without requiring a NAT Gateway for S3 traffic.

## Three-Tier Architecture

### 1. Presentation Tier

The presentation tier hosts and delivers the React frontend.

- Private Amazon S3 bucket.
- CloudFront content delivery.
- Origin Access Control for secure S3 access.
- CloudFront Function for client-side routing.
- HTTPS access using ACM certificates.
- Custom domain integration using Route 53.

### 2. Application Tier

The application tier runs the Spring Boot REST API.

- EC2 instances deployed in private subnets.
- Application Load Balancer deployed across public subnets.
- Target groups with application health checks.
- Optional Auto Scaling and Launch Templates.
- IAM-controlled access to backend artifacts.
- Private administrative access using EC2 Instance Connect Endpoint and bastion hosts.

### 3. Database Tier

The database tier provides persistent application storage.

- Amazon RDS MySQL.
- Private database subnet group.
- Security group restricted to backend application servers.
- No public database access.
- RDS-managed master credentials through Secrets Manager.

The database subnet group spans two Availability Zones. Multi-AZ database deployment can be configured separately.

## Security Architecture

The infrastructure implements multiple layers of security.

```mermaid
flowchart TD
    U[Users] -->|HTTPS| CF[CloudFront]
    CF -->|Restricted Origin Traffic| ALB[ALB Security Group]
    ALB -->|TCP 8081| EC2[Backend Security Group]
    EC2 -->|MySQL 3306| RDS[RDS Security Group]

    ADMIN[Administrator] --> B[Bastion Security Group]
    ADMIN --> E[Instance Connect Endpoint]
    B -->|SSH 22| EC2
    E -->|SSH 22| EC2
```

### Security Features

- Private application and database subnets.
- Security group-based access control.
- CloudFront managed origin-facing prefix list.
- Custom origin header verification.
- IAM roles and instance profiles.
- Bucket-specific S3 permissions.
- S3 public access blocking.
- S3 server-side encryption.
- HTTPS and ACM certificate support.
- Optional AWS WAF protection.
- Managed database credentials.

## Auto Scaling

The compute module supports two deployment modes.

| Feature | Static EC2 Mode | Auto Scaling Mode |
|---|---|---|
| Backend instances | Fixed | Dynamic |
| Launch Template | Disabled | Enabled |
| Auto Scaling Group | Disabled | Enabled |
| Minimum capacity | Not applicable | 2 |
| Desired capacity | Not applicable | 2 |
| Maximum capacity | Not applicable | 5 |
| CPU target utilization | Not applicable | 70% |

Auto Scaling can be enabled through the root Terraform configuration.

The target tracking policy adjusts backend capacity based on average CPU utilization.

Switching deployment modes may replace existing backend resources. Review the Terraform execution plan before applying configuration changes.

## Prerequisites

Before deploying the infrastructure, ensure the following requirements are satisfied:

- AWS account.
- Terraform installed.
- AWS CLI installed and configured.
- Git installed.
- Appropriate AWS IAM permissions.
- SSH public key.
- Valid AMI IDs or AMI selection configuration.
- Globally unique S3 bucket names.
- Registered domain name if custom DNS is enabled.
- Spring Boot JAR artifact and React production build.

Verify the installed tools:

```bash
terraform version
aws --version
git --version
```

Configure AWS authentication using an appropriate AWS CLI profile or IAM Identity Center.

Verify your AWS identity:

```bash
aws sts get-caller-identity
```

## Deployment Instructions

### Step 1: Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/Terraform_Three_Tier_AgriConnect_Deployment.git

cd Terraform_Three_Tier_AgriConnect_Deployment
```

### Step 2: Configure Terraform variables

Update the root `terraform.tfvars` file with the required configuration.

Configure the following:

- AWS region.
- VPC and subnet CIDR blocks.
- Availability Zones.
- EC2 instance configuration.
- Security group rules.
- RDS database configuration.
- S3 bucket names.
- Domain name and certificate configuration.
- Auto Scaling settings.
- WAF settings.

Do not store AWS credentials, database passwords, JWT secrets or other sensitive information in publicly committed configuration files.

### Step 3: Initialize Terraform

```bash
terraform init
```

This downloads the required providers and initializes the Terraform modules.

### Step 4: Format Terraform configuration

```bash
terraform fmt -recursive
```

### Step 5: Validate the configuration

```bash
terraform validate
```

### Step 6: Generate an execution plan

```bash
terraform plan -out=tfplan
```

Review the execution plan before proceeding.

### Step 7: Deploy the infrastructure

```bash
terraform apply tfplan
```

Terraform provisions the configured AWS infrastructure according to resource dependencies.

If DNS validation is enabled, ensure that the domain's authoritative name servers are configured correctly.

### Step 8: View infrastructure outputs

```bash
terraform output
```

The outputs provide information such as:

- VPC ID.
- Public and private subnet IDs.
- EC2 instance IDs and IP addresses.
- RDS endpoint.
- S3 bucket names.
- ALB DNS name.
- CloudFront distribution URL.
- Route 53 name servers.
- ACM certificate ARNs.

### Step 9: Deploy the application

After provisioning the infrastructure:

1. Build the Spring Boot application.
2. Upload the backend JAR to the backend artifact bucket.
3. Configure the application servers with Java, database connectivity and runtime secrets.
4. Start the Spring Boot application.
5. Build the React frontend.
6. Upload the frontend build files to the frontend S3 bucket.
7. Verify the target group health checks.
8. Test the application through CloudFront or the configured custom domain.

Application deployment and infrastructure provisioning are separate responsibilities unless application bootstrap automation is explicitly configured.

## Terraform State Management

Terraform maintains state to track deployed infrastructure and resource relationships.

Useful state management commands:

```bash
terraform state list
```

```bash
terraform show
```

```bash
terraform output
```

For team-based or production environments, an encrypted S3 remote backend with state locking is recommended.

Terraform state files and saved execution plans must not be committed to GitHub because they may contain sensitive infrastructure information.

## Terraform Best Practices

This project follows modular Infrastructure as Code practices:

- Reusable parent and child modules.
- Centralized variable configuration.
- Dynamic resource provisioning using `for_each`.
- Output-based resource dependencies.
- Separation of networking, security, compute, storage and database components.
- Configurable infrastructure features.
- Least-privilege access control.
- Infrastructure version control.
- Terraform formatting and validation.

## Deployment Verification

After deployment, verify the following:

- CloudFront successfully serves the React frontend.
- React client-side routing works after refreshing pages.
- API requests are forwarded to the Application Load Balancer.
- Backend instances pass target group health checks.
- Spring Boot connects successfully to RDS MySQL.
- Database access is restricted to backend instances.
- S3 buckets are not publicly accessible.
- HTTPS and custom domain configuration work correctly.
- Direct unauthorized access to the ALB is restricted.
- Auto Scaling and WAF work correctly when enabled.

## Destroy Infrastructure

To remove the provisioned AWS infrastructure:

```bash
terraform plan -destroy
```

```bash
terraform destroy
```

Review the destruction plan carefully before confirming.

Back up important application data before destroying the infrastructure. Non-empty S3 buckets, deletion protection and database snapshot settings may require additional cleanup.

## Cost Considerations

Deploying this infrastructure may incur AWS charges.

Potentially billable services include:

- Amazon EC2.
- Amazon RDS.
- Application Load Balancer.
- Amazon S3.
- Amazon CloudFront.
- Route 53.
- AWS WAF.
- AWS Secrets Manager.
- Public IPv4 addresses.
- Data transfer.

Configure AWS Budgets and billing alerts before deploying. Destroy unused infrastructure after completing testing.

## Future Enhancements

- CI/CD integration using GitHub Actions or Jenkins.
- Automated backend deployment using Ansible.
- Docker-based application deployment.
- Amazon ECR integration.
- ECS or Kubernetes-based container orchestration.
- CloudWatch monitoring and centralized logging.
- S3 remote Terraform state with locking.
- Separate development, staging and production environments.
- Automated infrastructure security scanning using Checkov and tfsec.
- Application vulnerability scanning using Trivy.
- Shared application file storage using Amazon S3.
- Automated backup and disaster recovery strategies.

## Project Status

The modular Terraform infrastructure implementation is available in this repository.

Auto Scaling and WAF are configurable features. Deployment readiness depends on environment-specific configuration, application setup, Terraform validation and end-to-end verification.

## Learning Outcomes

Through this project, I developed practical experience in:

- Designing three-tier AWS architectures.
- Building reusable Terraform modules.
- Managing nested module dependencies.
- Provisioning dynamic AWS infrastructure.
- Configuring private networking and secure connectivity.
- Implementing IAM roles and security groups.
- Configuring load balancing and Auto Scaling.
- Managing DNS and SSL/TLS certificates.
- Integrating CloudFront with private S3 and backend services.
- Applying Infrastructure as Code and DevOps best practices.

## Author

**Penumarthi Sai Surendra**

Interests: AWS Cloud, DevOps, DevSecOps, Terraform and Java Backend Development.

---

Built using Terraform and AWS to demonstrate modular, secure and scalable cloud infrastructure provisioning.
