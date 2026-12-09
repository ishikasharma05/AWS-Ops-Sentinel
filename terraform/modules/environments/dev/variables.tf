variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "ops-sentinel"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "container_image" {
  type    = string
  default = "nginx:latest"
}

variable "tags" {
  type = map(string)
  default = {
    Project     = "ops-sentinel"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}