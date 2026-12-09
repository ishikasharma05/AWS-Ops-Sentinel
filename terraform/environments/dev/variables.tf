variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "ops-sentinel"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "container_image" {
  description = "Docker image to deploy"
  type        = string
  default     = "nginx:latest"
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default = {
    Project     = "ops-sentinel"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}