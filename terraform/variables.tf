variable "student_id" {
  description = "Student ID used for resource naming"
  type        = string
  default     = "altsoebar0260239"
}

variable "use_emulator" {
  description = "Use AWS Emulator for local rehearsal"
  type        = bool
  default     = false
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "Project Bedrock VPC CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "project-bedrock"
}

variable "budget_alert_email" {
  description = "Email address for the AWS budget alert"
  type        = string
  default     = "tycoonwurld@gmail.com"
}