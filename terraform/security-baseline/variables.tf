variable "aws_region" {
  description = "AWS region to deploy security controls"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment tag applied to all resources"
  type        = string
  default     = "security-lab"
}

variable "cloudtrail_bucket_name" {
  description = "Globally unique S3 bucket name for CloudTrail logs"
  type        = string
  # You must set this — S3 bucket names are globally unique
  # Format suggestion: cloudtrail-logs-YOURNAME-ACCOUNTID
}