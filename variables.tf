variable "env" {
  description = "Deployment environment (dev, qa, stage)"
  type        = string
}

variable "region" {
  description = "AWS Region"
  type        = string
  default     = "eu-west-2"
}

variable "methods_generate_otp" {
  type    = list(string)
  default = ["POST", "OPTIONS"]
}

variable "methods_verify_user" {
  type    = list(string)
  default = ["POST", "OPTIONS"]
}

variable "methods_role_switch" {
  type    = list(string)
  default = ["POST", "OPTIONS"]
}

variable "methods_user" {
  type    = list(string)
  default = ["GET", "OPTIONS"]
}

variable "methods_user_userid" {
  type    = list(string)
  default = ["GET", "OPTIONS"]
}

variable "methods_user_update_userid" {
  type    = list(string)
  default = ["PATCH", "OPTIONS"]
}

variable "methods_user_delete_userid" {
  type    = list(string)
  default = ["DELETE", "OPTIONS"]
}

variable "methods_sso_code" {
  type    = list(string)
  default = ["OPTIONS", "POST"]
}

variable "hosted_zone_id" {
  description = "Route 53 Hosted Zone ID for bicsglobal.com"
  type        = string
  default     = ""
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN for the custom domain"
  type        = string
}

variable "aws_profile" {
  description = "AWS CLI profile to use for this environment"
  type        = string
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "az_count" {
  type    = number
  default = 2
}

variable "container_port" {
  type    = number
  default = 4070
}

variable "ecr_repo_name" {
  type    = string
  default = "mch-backend"
}

variable "ecr_image_tag" {
  type    = string
  default = "latest"
}

variable "service_name" {
  type    = string
  default = "mch-onboarding"
}

variable "container_name" {
  type    = string
  default = "onboarding"
}

variable "task_cpu" {
  type    = string
  default = "256"
}

variable "task_memory" {
  type    = string
  default = "512"
}

variable "desired_count" {
  type    = number
  default = 2
}

variable "lambda_artifact_bucket" {
  description = "S3 bucket for Lambda artifacts"
  type        = string
}