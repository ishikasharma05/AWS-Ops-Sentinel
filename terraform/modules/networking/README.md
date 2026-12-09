# Networking Module

This module creates a production-ready VPC structure for the AWS Ops Sentinel project.

## Resources Created

- VPC
- 2 Public Subnets (for ALB)
- 2 Private Subnets (for ECS Fargate tasks)
- Internet Gateway
- NAT Gateway + Elastic IP
- Public & Private Route Tables
- Security Groups for ALB and ECS

## Design Decisions

- **Public Subnets** → Application Load Balancer
- **Private Subnets** → ECS Fargate tasks (better security)
- Single NAT Gateway (cost optimization for learning)
- Multi-AZ design for high availability

## Usage Example

```hcl
module "networking" {
  source = "../../modules/networking"

  project_name = "ops-sentinel"
  environment  = "dev"
  vpc_cidr     = "10.0.0.0/16"

  tags = {
    Project     = "ops-sentinel"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}