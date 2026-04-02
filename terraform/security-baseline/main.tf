terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "cloudtrail" {
  source      = "../modules/cloudtrail"
  bucket_name = var.cloudtrail_bucket_name
  account_id  = data.aws_caller_identity.current.account_id
  environment = var.environment
}

module "guardduty" {
  source      = "../modules/guardduty"
  environment = var.environment
  alert_email = "your-email@gmail.com"  # Change this
}

module "security_hub" {
  source      = "../modules/security-hub"
  environment = var.environment

  depends_on = [module.guardduty]
}

module "config" {
  source             = "../modules/config"
  environment        = var.environment
  config_bucket_name = "aws-config-${data.aws_caller_identity.current.account_id}"
  account_id         = data.aws_caller_identity.current.account_id
}

# Pull current account info — used throughout modules
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}