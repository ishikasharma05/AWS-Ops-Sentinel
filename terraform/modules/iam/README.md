# IAM Module

This module creates the two required IAM roles for ECS Fargate.

## Roles Created

1. **ECS Task Execution Role**
   - Used by the ECS agent
   - Permissions: Pull images from ECR, write logs to CloudWatch

2. **ECS Task Role**
   - Used by the application running inside the container
   - Currently has minimal permissions (CloudWatch Logs)
   - Will be expanded later for Cost Explorer and remediation actions

## Design Principle

We follow **Least Privilege**.  
The Task Role starts with almost no permissions and we only add what is actually needed.