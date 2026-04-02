variable "environment" {
  type = string
}

variable "alert_email" {
  type        = string
  description = "Email address to receive GuardDuty alerts"
}