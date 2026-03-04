variable "env" {
  description = "Environment name (e.g., dev, staging, prod)"
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region to deploy resources"
  default     = "us-east-1"
}

variable "ecr_uri" {
  description = "ECR URI for the Docker images"
  type        = string
}

variable "datadog_uri" {
  description = "Datadog URI, varies by region"
  type        = string
}

variable "datadog_api_key" {
  description = "Datadog API Key"
  type        = string
  sensitive   = true
}