variable "aws_region" {
  description = "AWS region for the EKS infrastructure"
  type        = string
}

variable "project_name" {
  description = "Name used to identify project resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  validation {
    condition     = contains(["dev", "test", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, test, staging, or prod."
  }
}


variable "owner" {
  description = "Responsible for infrastructure"
  type        = string
}

variable "cluster_admin_role_arn" {
  description = "Iam role granted administrator access to the EKS cluster"
  type        = string

  validation {
    condition     = startswith(var.cluster_admin_role_arn, "arn:aws:iam::")
    error_message = "The cluster administrator must be an IAM role or user ARN."
  }
}

variable "endpoint_public_access_cidrs" {
  description = "IAM principals granted access to the EKS cluster"
  type        = list(string)
  sensitive   = true
}
