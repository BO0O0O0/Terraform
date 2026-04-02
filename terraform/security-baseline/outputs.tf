output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "cloudtrail_bucket" {
  value = var.cloudtrail_bucket_name
}