# AWS Ops Sentinel

**Self-healing, cost-aware observability platform on AWS, fully managed as code.**

AWS Ops Sentinel detects problems, takes automated remediation actions, weighs the cost impact, and can optionally use AI to summarize incidents.

---

## Overview

This project demonstrates modern DevOps and Platform Engineering practices:

- **Infrastructure as Code** with modular Terraform
- **Secure CI/CD** with GitHub Actions and OIDC (no long-lived AWS access keys)
- **Containerized app** running on ECS Fargate
- **Application Load Balancer** with health checks
- **Foundation for self-healing and cost-aware automation**

## Roadmap

The project is being built in phases.

| Phase | Focus                                      | Status       |
|:-----:|--------------------------------------------|--------------|
| 1     | Foundation (VPC, IAM, ALB, ECS)            | ✅ Completed |
| 2     | Monitoring and alerting                    | 🔜 Next      |
| 3     | Automated remediation (self-healing)       | 📅 Planned   |
| 4     | Cost awareness and optional AI summaries   | 📅 Planned   |

## Architecture

```mermaid
flowchart TD
    A[Internet] --> B[Application Load Balancer<br/>public subnets]
    B --> C[ECS Fargate Tasks<br/>private subnets]
    C --> D[CloudWatch Logs]
```

**Key design decisions**

- ALB in public subnets, ECS tasks in private subnets for better security
- Single NAT Gateway to keep costs low while learning
- Least-privilege IAM roles
- Modular Terraform structure

## Tech Stack

| Area      | Tools                                          |
|-----------|------------------------------------------------|
| Cloud     | AWS (ECS Fargate, ALB, VPC, IAM, CloudWatch)   |
| IaC       | Terraform                                      |
| CI/CD     | GitHub Actions + OIDC                          |
| App       | Python (FastAPI)                               |
| Container | Docker                                         |

## Project Structure

```text
AWS-Ops-Sentinel/
├── app/                      # FastAPI application
│   ├── main.py
│   ├── Dockerfile
│   └── requirements.txt
├── terraform/
│   ├── modules/
│   │   ├── networking/
│   │   ├── iam/
│   │   ├── alb/
│   │   └── ecs/
│   └── environments/
│       └── dev/
├── .github/workflows/        # CI/CD (coming soon)
└── README.md
```

## Getting Started

### Prerequisites

- An AWS account with credentials configured locally
- [Terraform](https://developer.hashicorp.com/terraform/install)
- [AWS CLI](https://aws.amazon.com/cli/)
- [Docker](https://docs.docker.com/get-docker/)

### Deploy (local)

> ⚠️ **Cost warning:** this creates real AWS resources, especially a NAT Gateway, which is billed hourly. Always destroy the stack after testing.

```bash
cd terraform/environments/dev
terraform init
terraform plan
terraform apply
```

### Clean up

```bash
terraform destroy
```

## Current Status

**Done (Phase 1)**

- [x] Modular Terraform (networking, IAM, ALB, ECS)
- [x] FastAPI application with a `/health` endpoint
- [x] Security groups and private networking

**Upcoming**

- [ ] GitHub Actions + OIDC pipeline
- [ ] Push custom image to Amazon ECR
- [ ] CloudWatch alarms and notifications
- [ ] Automated remediation (self-healing)
- [ ] Cost guardrails

## Learning Goals

- Production-style Terraform modules
- Secure CI/CD using OIDC
- ECS Fargate networking patterns
- Least-privilege IAM design
- Observability and self-healing concepts
- Cost-aware infrastructure design

## Author

**Ishika Anup Sharma**, Cloud & DevOps Engineer

- GitHub: [ishikasharma05](https://github.com/ishikasharma05)
- LinkedIn: [ishika-sharma-connect](https://www.linkedin.com/in/ishika-sharma-connect/)